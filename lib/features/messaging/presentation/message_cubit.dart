import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/core/list_load_mixin.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/messaging/domain/message_gateway.dart';
import 'package:legalhub/features/messaging/domain/message_thread.dart';
import 'message_state.dart';

/// Owns the thread-list surface (Phase 9, slice 9.1).
///
/// [load] fetches the synthetic thread-metadata list on screen open (the
/// screen wires it after first frame, matching the vault/discovery/matters
/// pattern). Thread metadata only — nothing but the D-MSG4 surface ever
/// crosses the [MessageGateway] boundary, and there is no message body
/// anywhere on the type (D-MSG1 body-less line). Widgets render
/// [MessageState] and dispatch intents; they never call the gateway directly.
class MessageCubit extends Cubit<MessageState>
    with ListLoadMixin<MessageThread, MessageState> {
  MessageCubit(this._gateway) : super(const MessageState());

  final MessageGateway _gateway;

  @override
  ViewState<List<MessageThread>> viewOf(MessageState state) => state.threads;

  @override
  MessageState withView(
    MessageState state,
    ViewState<List<MessageThread>> view,
  ) => state.copyWith(threads: view);

  /// Loads the synthetic thread-metadata list. The initial state is already
  /// loading, so the first open never re-emits a redundant loading frame; a
  /// retry after an error re-enters loading. An empty list maps to
  /// [ViewEmpty]; a failure to [ViewError].
  Future<void> load() =>
      loadList(fetch: _gateway.fetchThreads, dedupeInFlight: true);
}
