import 'dart:async';

import 'package:legalhub/data/supabase_seam.dart';
import 'package:legalhub/data/supabase_wire.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'supabase_conflict_waiver_api.dart';

/// A PostgREST RPC call: function name + named params → response.
typedef ConflictWaiverRpcCaller =
    Future<PostgrestResponse<dynamic>> Function(
      String function,
      Map<String, dynamic> params,
    );

/// [SupabaseConflictWaiverApi] backed by the PostgREST client.
///
/// A data-layer file whose only job is holding the provider import:
/// parameters in, plain map rows out, and PostgrestExceptions mapped to
/// [SupabaseConflictWaiverException]s at the seam (the platform-admin
/// precedent).
class SupabaseConflictWaiverApiImpl implements SupabaseConflictWaiverApi {
  SupabaseConflictWaiverApiImpl(this._rpcCaller);

  /// Binds to the app-level client after `Supabase.initialize`.
  factory SupabaseConflictWaiverApiImpl.bind() =>
      SupabaseConflictWaiverApiImpl(_boundRpc);

  static Future<PostgrestResponse<dynamic>> _boundRpc(
    String function,
    Map<String, dynamic> params,
  ) {
    return SupabaseSeam.boundRpc(function, params);
  }

  final ConflictWaiverRpcCaller _rpcCaller;

  @override
  Future<List<Map<String, dynamic>>> listWaivers({
    required String organizationId,
    int limit = 200,
    int offset = 0,
  }) => _run(
    () => _rpc(SupabaseRpcs.listConflictWaivers, <String, dynamic>{
      'p_organization_id': organizationId,
      'p_limit': limit,
      'p_offset': offset,
    }),
  );

  @override
  Future<List<Map<String, dynamic>>> createWaiver({
    required String organizationId,
    required String entityName,
    required String reference,
    required String practiceArea,
    required String justification,
    required bool urgent,
  }) => _run(
    () => _rpc(SupabaseRpcs.createConflictWaiver, <String, dynamic>{
      'p_organization_id': organizationId,
      'p_entity_name': entityName,
      'p_reference': reference,
      'p_practice_area': practiceArea,
      'p_justification': justification,
      'p_urgent': urgent,
    }),
  );

  @override
  Future<List<Map<String, dynamic>>> decideWaiver({
    required String waiverId,
    required bool approve,
  }) => _run(
    () => _rpc(SupabaseRpcs.decideConflictWaiver, <String, dynamic>{
      'p_id': waiverId,
      'p_approve': approve,
    }),
  );

  /// Runs one RPC and extracts plain map rows, mapping every failure mode
  /// to the typed seam exception (PostgREST denial/unknown verbatim kinds;
  /// timeouts and transport failures as provider-unavailable).
  Future<List<Map<String, dynamic>>> _run(
    Future<PostgrestResponse<dynamic>> Function() call,
  ) async {
    try {
      return _rowsFrom(await call());
    } on TimeoutException {
      throw const SupabaseConflictWaiverException(
        kind: SupabaseConflictWaiverFailureKind.providerUnavailable,
        message: conflictWaiverRequestFailedMessage,
      );
    } on PostgrestException catch (e) {
      throw SupabaseConflictWaiverException(
        kind: _kindFor(e),
        message: conflictWaiverRequestFailedMessage,
      );
    } on Exception {
      throw const SupabaseConflictWaiverException(
        kind: SupabaseConflictWaiverFailureKind.providerUnavailable,
        message: conflictWaiverRequestFailedMessage,
      );
    }
  }

  Future<PostgrestResponse<dynamic>> _rpc(
    String function,
    Map<String, dynamic> params,
  ) => _rpcCaller(function, params);

  List<Map<String, dynamic>> _rowsFrom(PostgrestResponse<dynamic> response) {
    final Object? data = response.data;
    if (data is! List<dynamic>) {
      return const <Map<String, dynamic>>[];
    }
    return data.whereType<Map<String, dynamic>>().toList(growable: false);
  }

  SupabaseConflictWaiverFailureKind _kindFor(PostgrestException e) {
    if (e.message.toLowerCase().contains('permission denied')) {
      return SupabaseConflictWaiverFailureKind.denied;
    }
    return SupabaseConflictWaiverFailureKind.unknown;
  }
}
