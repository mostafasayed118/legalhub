import 'dart:async';

import 'package:legalhub/data/postgrest_failures.dart';
import 'package:legalhub/data/supabase_seam.dart';
import 'package:legalhub/data/supabase_wire.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'supabase_platform_admin_api.dart';

/// A PostgREST RPC call: function name + named params → response.
///
/// Kept a plain function type so tests inject a closure and the impl is the
/// only file that ever touches provider types (the production binding below
/// adapts the real client). Mirrors the organization seam's `OrgRpcCaller`.
typedef PlatformAdminRpcCaller =
    Future<PostgrestResponse<dynamic>> Function(
      String function,
      Map<String, dynamic> params,
    );

/// [SupabasePlatformAdminApi] backed by the PostgREST client.
///
/// A data-layer file whose only job is holding the provider import:
/// parameters in, plain map rows/scalars out, and PostgrestExceptions mapped
/// to [SupabasePlatformAdminException]s at the seam.
class SupabasePlatformAdminApiImpl implements SupabasePlatformAdminApi {
  SupabasePlatformAdminApiImpl(this._rpcCaller);

  /// Binds to the app-level client after `Supabase.initialize`. Kept a
  /// factory so tests can construct the impl with any callable stub.
  factory SupabasePlatformAdminApiImpl.bind() =>
      SupabasePlatformAdminApiImpl(_boundRpc);

  /// Shared seam binding ([SupabaseSeam.boundRpc]).
  static Future<PostgrestResponse<dynamic>> _boundRpc(
    String function,
    Map<String, dynamic> params,
  ) {
    return SupabaseSeam.boundRpc(function, params);
  }

  final PlatformAdminRpcCaller _rpcCaller;

  /// The RPCs' server-side default page (they clamp to 1..500). Sent
  /// explicitly so the client stops relying on the SQL default. Lists page
  /// by offset until a short page returns (LH-AUD-003): returning only the
  /// first 200 rows silently truncated every admin list past the cap.
  static const int _pageSize = 200;

  /// Fetches every page of a `p_limit`/`p_offset` list RPC: requests pages
  /// at offsets 0, 200, 400, … until a page returns fewer than [_pageSize]
  /// rows (the last page), accumulating all rows in server order.
  Future<List<Map<String, dynamic>>> _fetchAllPages(
    Future<PostgrestResponse<dynamic>> Function(int offset) call,
  ) async {
    final List<Map<String, dynamic>> rows = <Map<String, dynamic>>[];
    int offset = 0;
    while (true) {
      final List<Map<String, dynamic>> page = _rowsFrom(await call(offset));
      rows.addAll(page);
      if (page.length < _pageSize) {
        return rows;
      }
      offset += _pageSize;
    }
  }

  /// Every RPC goes through here so the shared seam deadline
  /// ([SupabaseSeam.boundRpc]) can never cross this boundary as a raw
  /// [TimeoutException] (audit 2026-10-27, F3). A stalled transport is a
  /// typed unavailable; the existing `on PostgrestException` mapping on each
  /// method is untouched (PostgREST failures pass through unchanged).
  Future<PostgrestResponse<dynamic>> _rpc(
    String function,
    Map<String, dynamic> params,
  ) async {
    try {
      return await _rpcCaller(function, params);
    } on TimeoutException {
      throw const SupabasePlatformAdminException(
        kind: SupabasePlatformAdminFailureKind.providerUnavailable,
        message: platformAdminRequestFailedMessage,
      );
    }
  }

  @override
  Future<List<Map<String, dynamic>>> listOrganizations() async {
    try {
      return await _fetchAllPages(
        (int offset) => _rpc(
          SupabaseRpcs.listOrganizationsMetadata,
          <String, dynamic>{'p_limit': _pageSize, 'p_offset': offset},
        ),
      );
    } on PostgrestException catch (e) {
      throw SupabasePlatformAdminException(
        kind: _kindFor(e),
        message: platformAdminRequestFailedMessage,
      );
    }
  }

  @override
  Future<List<Map<String, dynamic>>> listMembers() async {
    try {
      return await _fetchAllPages(
        (int offset) => _rpc(
          SupabaseRpcs.listMembersMetadata,
          <String, dynamic>{'p_limit': _pageSize, 'p_offset': offset},
        ),
      );
    } on PostgrestException catch (e) {
      throw SupabasePlatformAdminException(
        kind: _kindFor(e),
        message: platformAdminRequestFailedMessage,
      );
    }
  }

  @override
  Future<void> suspendMembership({
    required String organizationId,
    required String userId,
  }) => _runVoidRpc(SupabaseRpcs.suspendMembershipPlatform, <String, dynamic>{
    'p_organization_id': organizationId,
    'p_user_id': userId,
  });

  @override
  Future<void> reactivateMembership({
    required String organizationId,
    required String userId,
  }) => _runVoidRpc(
    SupabaseRpcs.reactivateMembershipPlatform,
    <String, dynamic>{'p_organization_id': organizationId, 'p_user_id': userId},
  );

  @override
  Future<void> deleteDemoAccount({required String userId}) => _runVoidRpc(
    SupabaseRpcs.deleteDemoAccount,
    <String, dynamic>{'p_user_id': userId},
  );

  @override
  Future<List<Map<String, dynamic>>> readPlatformAudit() async {
    try {
      return await _fetchAllPages(
        (int offset) => _rpc(SupabaseRpcs.readPlatformAudit, <String, dynamic>{
          'p_limit': _pageSize,
          'p_offset': offset,
        }),
      );
    } on PostgrestException catch (e) {
      throw SupabasePlatformAdminException(
        kind: _kindFor(e),
        message: platformAdminRequestFailedMessage,
      );
    } on Exception {
      // A non-Postgrest provider failure (network/transport) is a typed
      // unavailable, never a raw exception across the seam (the auth/storage
      // impls' defensive-catch precedent).
      throw const SupabasePlatformAdminException(
        kind: SupabasePlatformAdminFailureKind.providerUnavailable,
        message: platformAdminRequestFailedMessage,
      );
    }
  }

  @override
  Future<List<Map<String, dynamic>>> readOrgAudit(String organizationId) async {
    try {
      try {
        return await _fetchAllPages(
          (int offset) => _readOrgAuditRpc(organizationId, offset),
        );
      } on PostgrestException catch (e) {
        if (!_isFunctionNotFound(e)) {
          rethrow;
        }
        // Legacy live zero-argument signature (pre-P1.3): it returns the
        // full org trail in one call, so the fallback needs no paging.
        return _rowsFrom(
          await _rpc(SupabaseRpcs.readOrgAudit, const <String, dynamic>{}),
        );
      }
    } on PostgrestException catch (e) {
      throw SupabasePlatformAdminException(
        kind: _kindFor(e),
        message: platformAdminRequestFailedMessage,
      );
    } on Exception {
      throw const SupabasePlatformAdminException(
        kind: SupabasePlatformAdminFailureKind.providerUnavailable,
        message: platformAdminRequestFailedMessage,
      );
    }
  }

  /// One parameterized `read_org_audit` page. The zero-argument fallback
  /// for a not-yet-migrated live DB lives in [readOrgAudit] (it returns the
  /// full trail, so it must not sit inside the paging loop).
  Future<PostgrestResponse<dynamic>> _readOrgAuditRpc(
    String organizationId,
    int offset,
  ) async {
    return _rpc(SupabaseRpcs.readOrgAudit, <String, dynamic>{
      'p_organization_id': organizationId,
      'p_limit': _pageSize,
      'p_offset': offset,
    });
  }

  /// True when PostgREST reports that the called function (or that exact
  /// signature) is not installed — the live-DB compatibility fallback trigger.
  bool _isFunctionNotFound(PostgrestException e) {
    if (e.code == PostgrestCodes.schemaCacheMiss ||
        e.code == PostgrestCodes.undefinedFunction) {
      return true;
    }
    final String message = e.message.toLowerCase();
    return message.contains('could not find the function') ||
        (message.contains('function') && message.contains('does not exist'));
  }

  /// Extracts the plain map rows from an RPC response, skipping any
  /// non-map entries (the list-shaped RPCs' shared shape guard).
  List<Map<String, dynamic>> _rowsFrom(PostgrestResponse<dynamic> response) {
    final Object? data = response.data;
    if (data is! List<dynamic>) {
      return const <Map<String, dynamic>>[];
    }
    return data.whereType<Map<String, dynamic>>().toList(growable: false);
  }

  Future<void> _runVoidRpc(String function, Map<String, dynamic> params) async {
    try {
      await _rpc(function, params);
    } on PostgrestException catch (e) {
      throw SupabasePlatformAdminException(
        kind: _kindFor(e),
        message: platformAdminRequestFailedMessage,
      );
    }
  }

  /// Maps a PostgrestException to the provider-neutral failure kind.
  /// Message fragments are the stable RPC raise texts; everything else is
  /// [SupabasePlatformAdminFailureKind.unknown] with the message preserved.
  SupabasePlatformAdminFailureKind _kindFor(PostgrestException e) {
    final String message = e.message.toLowerCase();
    if (message.contains('permission denied') ||
        message.contains('cannot delete your own account')) {
      return SupabasePlatformAdminFailureKind.denied;
    }
    return SupabasePlatformAdminFailureKind.unknown;
  }
}
