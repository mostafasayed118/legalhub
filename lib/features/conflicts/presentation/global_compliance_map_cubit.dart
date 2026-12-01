import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/global_compliance_map.dart';

class GlobalComplianceMapState extends Equatable {
  const GlobalComplianceMapState({
    this.view = const ViewLoading<GlobalComplianceMap>(),
  });

  final ViewState<GlobalComplianceMap> view;

  @override
  List<Object?> get props => <Object?>[view];
}

/// Loads the demo compliance map.
class GlobalComplianceMapCubit extends Cubit<GlobalComplianceMapState> {
  GlobalComplianceMapCubit(this._gateway)
    : super(const GlobalComplianceMapState());

  final GlobalComplianceMapGateway _gateway;

  Future<void> load() async {
    emit(const GlobalComplianceMapState());
    try {
      final GlobalComplianceMap map = await _gateway.load();
      emit(GlobalComplianceMapState(view: ViewSuccess(map)));
    } on Exception {
      emit(
        const GlobalComplianceMapState(
          view: ViewError<GlobalComplianceMap>(
            AppError(
              code: 'compliance_map_unavailable',
              userMessage: 'The compliance map could not be loaded.',
            ),
          ),
        ),
      );
    }
  }
}
