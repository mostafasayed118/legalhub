import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/list_load_mixin.dart';
import 'package:legalhub/core/list_read_cache.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/matters/domain/matter.dart';
import 'package:legalhub/features/matters/domain/matter_gateway.dart';
import 'package:legalhub/features/video/domain/video_gateway.dart';
import 'package:legalhub/features/video/domain/video_session.dart';
import 'package:legalhub/features/video/domain/video_token.dart';
import 'package:legalhub/shared/state/write_gate.dart';
import 'package:legalhub/shared/text/trim.dart';
import 'video_state.dart';

/// Owns the video-consultation surface's reads and lifecycle writes.
///
/// [load] reads the active organization's sessions and orders them live →
/// scheduled → ended → cancelled. [fetchToken] is the join authorisation
/// step; [create] / [end] return the typed [AppError] on failure and null on
/// success so the sheet and the confirm dialog can render localized inline
/// copy. [loadMatters] feeds the create sheet's optional matter picker.
class VideoCubit extends Cubit<VideoState>
    with ListLoadMixin<VideoSession, VideoState> {
  VideoCubit(this._gateway, this._matterGateway) : super(const VideoState());

  final VideoGateway _gateway;
  final MatterGateway _matterGateway;

  final WriteGate _writeGate = WriteGate();

  /// 45 s bounds cross-device staleness while serving a re-navigation from
  /// memory (the approvals reference).
  final ListReadCache<Result<List<VideoSession>>> _cache =
      ListReadCache<Result<List<VideoSession>>>();

  @override
  ListReadCache<Result<List<VideoSession>>>? get listCache => _cache;

  @override
  String? get listCacheKey => 'video';

  /// Own writes must never be served from the pre-write page.
  Future<void> _reloadAfterWrite() async {
    _cache.invalidateAll();
    await load();
  }

  @override
  ViewState<List<VideoSession>> viewOf(VideoState state) => state.sessions;

  @override
  VideoState withView(VideoState state, ViewState<List<VideoSession>> view) =>
      state.copyWith(sessions: view);

  Future<void> load() =>
      loadList(fetch: _gateway.fetchSessions, refine: _ordered);

  Future<Result<List<Matter>>> loadMatters() => _matterGateway.fetchMatters();

  /// Fetches the room token for [sessionId] (the join authorisation step).
  Future<Result<VideoToken>> fetchToken(String sessionId) =>
      _gateway.fetchToken(sessionId);

  Future<AppError?> create({
    String? matterId,
    String? bookingId,
    DateTime? scheduledAt,
  }) {
    return _writeGate.run<String>(
      isClosed: () => isClosed,
      write: () => _gateway.createSession(
        matterId: trimOrNull(matterId),
        bookingId: trimOrNull(bookingId),
        scheduledAt: scheduledAt,
      ),
      onSuccess: _reloadAfterWrite,
    );
  }

  /// Ends [id]. Returns null on success, the failure's [AppError] otherwise.
  Future<AppError?> end(String id) {
    return _writeGate.run<void>(
      isClosed: () => isClosed,
      write: () => _gateway.end(id),
      onSuccess: _reloadAfterWrite,
    );
  }

  /// Live first, then upcoming (soonest first), then ended/cancelled
  /// (most recent first). Id is the deterministic tie-break.
  List<VideoSession> _ordered(List<VideoSession> sessions) {
    final List<VideoSession> ordered = List<VideoSession>.of(sessions);
    ordered.sort((VideoSession a, VideoSession b) {
      final int rank = _rank(a.status).compareTo(_rank(b.status));
      if (rank != 0) {
        return rank;
      }
      final DateTime? aDate = a.scheduledAt ?? a.startedAt ?? a.endedAt;
      final DateTime? bDate = b.scheduledAt ?? b.startedAt ?? b.endedAt;
      if (aDate != null && bDate != null) {
        final int byDate = a.status == VideoSessionStatus.scheduled
            ? aDate.compareTo(bDate)
            : bDate.compareTo(aDate);
        if (byDate != 0) {
          return byDate;
        }
      } else if (aDate != null) {
        return -1;
      } else if (bDate != null) {
        return 1;
      }
      return a.id.compareTo(b.id);
    });
    return ordered;
  }

  int _rank(VideoSessionStatus status) => switch (status) {
    VideoSessionStatus.live => 0,
    VideoSessionStatus.scheduled => 1,
    VideoSessionStatus.ended => 2,
    VideoSessionStatus.cancelled => 3,
  };
}
