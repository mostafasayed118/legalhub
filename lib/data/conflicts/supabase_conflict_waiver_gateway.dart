import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';

import 'supabase_conflict_waiver_api.dart';

/// [ConflictWaiverGateway] backed by the Supabase provider via
/// [SupabaseConflictWaiverApi] (LH-AUD-004 first slice).
///
/// Domain mapping happens here: raw rows become [ConflictWaiver]s, the
/// server status vocabulary maps onto [WaiverStatus] (an unknown status is
/// provider drift — a [FormatException], never a silent default), and the
/// typed seam exception propagates so the cubits' existing `on Exception`
/// handling renders the unavailable state. The active organization is
/// resolved lazily through the injected callback so the data layer never
/// imports the app layer (the research/compliance precedent); the server
/// re-derives membership per request regardless.
class SupabaseConflictWaiverGateway implements ConflictWaiverGateway {
  SupabaseConflictWaiverGateway(this._api, {required this.organizationId});

  final SupabaseConflictWaiverApi _api;
  final String? Function() organizationId;

  /// Page size sent to `list_conflict_waivers` (server clamps to 1..500).
  static const int _pageSize = 200;

  @override
  Future<List<ConflictWaiver>> list() async {
    final String organizationId = _requireOrganizationId();
    final List<ConflictWaiver> rows = <ConflictWaiver>[];
    int offset = 0;
    while (true) {
      final List<Map<String, dynamic>> page = await _api.listWaivers(
        organizationId: organizationId,
        limit: _pageSize,
        offset: offset,
      );
      rows.addAll(page.map(_fromRow));
      if (page.length < _pageSize) {
        return rows;
      }
      offset += _pageSize;
    }
  }

  @override
  Future<ConflictWaiver?> find(String id) async {
    // The slice has no get-by-id RPC: the review screen resolves its row
    // from the same org-scoped list the status screen renders.
    for (final ConflictWaiver row in await list()) {
      if (row.id == id) {
        return row;
      }
    }
    return null;
  }

  @override
  Future<ConflictWaiver> request(ConflictWaiverDraft draft) async {
    final String organizationId = _requireOrganizationId();
    final List<Map<String, dynamic>> rows = await _api.createWaiver(
      organizationId: organizationId,
      entityName: draft.entityName,
      reference: draft.reference,
      practiceArea: draft.practiceArea,
      justification: draft.justification,
      urgent: draft.urgent,
    );
    if (rows.isEmpty) {
      throw const SupabaseConflictWaiverException(
        kind: SupabaseConflictWaiverFailureKind.unknown,
        message: conflictWaiverRequestFailedMessage,
      );
    }
    return _fromRow(rows.first);
  }

  @override
  Future<ConflictWaiver?> decide(String id, {required bool approve}) async {
    final List<Map<String, dynamic>> rows = await _api.decideWaiver(
      waiverId: id,
      approve: approve,
    );
    if (rows.isEmpty) {
      return null;
    }
    return _fromRow(rows.first);
  }

  String _requireOrganizationId() {
    final String? organizationId = this.organizationId();
    if (organizationId == null) {
      // No active organization selected: a typed unavailable, never an
      // empty success pretending the firm has no waivers.
      throw const SupabaseConflictWaiverException(
        kind: SupabaseConflictWaiverFailureKind.unknown,
        message: conflictWaiverRequestFailedMessage,
      );
    }
    return organizationId;
  }

  ConflictWaiver _fromRow(Map<String, dynamic> row) {
    return ConflictWaiver(
      id: _requiredString(row, 'id'),
      entityName: _requiredString(row, 'entity_name'),
      reference: _requiredString(row, 'reference'),
      practiceArea: _requiredString(row, 'practice_area'),
      submittedAt: _requiredDateTime(row, 'created_at'),
      status: _statusFromServer(row['status']),
      lastActionAt: _optionalDateTime(row, 'decided_at'),
      justification: _optionalString(row, 'justification'),
    );
  }

  WaiverStatus _statusFromServer(Object? value) {
    return switch (value) {
      'approved' => WaiverStatus.approved,
      'under_review' => WaiverStatus.underReview,
      'action_required' => WaiverStatus.actionRequired,
      _ => throw FormatException('Unknown waiver status: $value'),
    };
  }

  String _requiredString(Map<String, dynamic> row, String key) {
    final Object? value = row[key];
    if (value is String) {
      return value;
    }
    throw FormatException('Waiver row $key is not a string: $value');
  }

  String? _optionalString(Map<String, dynamic> row, String key) {
    final Object? value = row[key];
    if (value == null) {
      return null;
    }
    if (value is String) {
      return value;
    }
    throw FormatException('Waiver row $key is not a string: $value');
  }

  DateTime _requiredDateTime(Map<String, dynamic> row, String key) {
    final DateTime? parsed = _optionalDateTime(row, key);
    if (parsed == null) {
      throw FormatException('Waiver row $key missing/unparseable');
    }
    return parsed;
  }

  DateTime? _optionalDateTime(Map<String, dynamic> row, String key) {
    final Object? value = row[key];
    if (value == null) {
      return null;
    }
    if (value is String) {
      final DateTime? parsed = DateTime.tryParse(value);
      if (parsed != null) {
        return parsed.toLocal();
      }
    }
    throw FormatException('Waiver row $key is not a timestamp: $value');
  }
}
