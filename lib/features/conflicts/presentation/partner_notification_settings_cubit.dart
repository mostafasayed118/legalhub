import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/partner_notification_settings.dart';

class PartnerNotificationSettingsState extends Equatable {
  const PartnerNotificationSettingsState({
    this.view = const ViewLoading<PartnerNotificationSettings>(),
    this.toggles = const <String, bool>{},
    this.quietMode = false,
  });

  final ViewState<PartnerNotificationSettings> view;
  final Map<String, bool> toggles;
  final bool quietMode;

  /// Whether the channel delivers while the quiet mode is off.
  bool isEnabled(String id) => !quietMode && (toggles[id] ?? false);

  @override
  List<Object?> get props => <Object?>[view, toggles, quietMode];
}

/// Loads the demo notification settings and owns the toggles and quiet mode.
class PartnerNotificationSettingsCubit
    extends Cubit<PartnerNotificationSettingsState> {
  PartnerNotificationSettingsCubit(this._gateway)
    : super(const PartnerNotificationSettingsState());

  final PartnerNotificationSettingsGateway _gateway;

  Future<void> load() async {
    emit(const PartnerNotificationSettingsState());
    try {
      final PartnerNotificationSettings settings = await _gateway.load();
      emit(
        PartnerNotificationSettingsState(
          view: ViewSuccess(settings),
          toggles: settings.defaults,
          quietMode: settings.quietMode,
        ),
      );
    } on Exception {
      emit(
        const PartnerNotificationSettingsState(
          view: ViewError<PartnerNotificationSettings>(
            AppError(
              code: 'notification_settings_unavailable',
              userMessage: 'The notification settings could not be loaded.',
            ),
          ),
        ),
      );
    }
  }

  void toggle(String id) {
    final bool current = state.toggles[id] ?? false;
    emit(
      PartnerNotificationSettingsState(
        view: state.view,
        toggles: <String, bool>{...state.toggles, id: !current},
        quietMode: state.quietMode,
      ),
    );
  }

  void setQuietMode(bool quiet) {
    emit(
      PartnerNotificationSettingsState(
        view: state.view,
        toggles: state.toggles,
        quietMode: quiet,
      ),
    );
  }

  void reset() {
    final ViewState<PartnerNotificationSettings> current = state.view;
    if (current is! ViewSuccess<PartnerNotificationSettings>) {
      return;
    }
    emit(
      PartnerNotificationSettingsState(
        view: current,
        toggles: current.data.defaults,
        quietMode: current.data.quietMode,
      ),
    );
  }
}
