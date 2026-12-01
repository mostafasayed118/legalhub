import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';

/// Submission state for the waiver request form: in flight, or failed.
class ConflictWaiverRequestState extends Equatable {
  const ConflictWaiverRequestState({
    this.submitting = false,
    this.failed = false,
  });

  final bool submitting;
  final bool failed;

  @override
  List<Object?> get props => <Object?>[submitting, failed];
}

/// Submits a [ConflictWaiverDraft] through the gateway. Returns the created
/// waiver on success (the screen pops with `true`) and null on failure.
class ConflictWaiverRequestCubit extends Cubit<ConflictWaiverRequestState> {
  ConflictWaiverRequestCubit(this._gateway)
    : super(const ConflictWaiverRequestState());

  final ConflictWaiverGateway _gateway;

  Future<ConflictWaiver?> submit(ConflictWaiverDraft draft) async {
    if (state.submitting) {
      return null;
    }
    emit(const ConflictWaiverRequestState(submitting: true));
    try {
      final ConflictWaiver waiver = await _gateway.request(draft);
      emit(const ConflictWaiverRequestState());
      return waiver;
    } on Exception {
      emit(const ConflictWaiverRequestState(failed: true));
      return null;
    }
  }
}
