import 'package:legalhub/core/errors/result.dart';

import 'discussion.dart';

/// Read-only integration boundary for the demo Matter Discussion surface.
///
/// There is deliberately **no write method**: the composer appends locally
/// in `DiscussionThreadCubit` and never calls a gateway, so no send, edit,
/// attachment upload or citation write path exists to wire to a backend.
/// Return convention matches the project's [Result] boundary (§D.4) —
/// failures arrive as `Failure` with `AppError`, never raw exceptions.
abstract interface class DiscussionGateway {
  /// The synthetic discussion list (three deterministic threads).
  Future<Result<List<DiscussionThread>>> fetchThreads();

  /// One thread's transcript, or a `discussion_not_found` failure for an
  /// unknown id (a deep link may carry a stale synthetic id).
  Future<Result<DiscussionThreadDetail>> fetchThread(String threadId);
}
