import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/video/domain/video_gateway.dart';
import 'package:legalhub/features/video/domain/video_room_controller.dart';
import 'package:legalhub/features/video/domain/video_session.dart';
import 'package:legalhub/features/video/domain/video_token.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

import 'video_call_cubit.dart';
import 'video_call_state.dart';
import 'video_participants_view.dart';

/// Arguments for the DI-registered per-call cubit factory.
typedef VideoCallCubitArgs = ({
  VideoSession session,
  VideoToken token,
  bool canEnd,
  VideoRoomController controller,
});

/// The real in-call surface (design §6; plan Task 7).
///
/// Rendering only: it forwards OS lifecycle to [VideoCallCubit] and renders
/// [VideoCallState]. Room lifecycle, media calls and gateway writes live in
/// the cubit; SDK types never cross into presentation (audit Fix 1).
class VideoCallScreen extends StatefulWidget {
  const VideoCallScreen({
    required this.session,
    required this.token,
    required this.gateway,
    this.controller,
    this.participantsView,
    this.canEnd = false,
    this.cubit,
    super.key,
  });

  final VideoSession session;
  final VideoToken token;
  final VideoGateway gateway;
  final VideoRoomController? controller;
  final VideoParticipantsViewBuilder? participantsView;
  final bool canEnd;

  /// Injected by tests; production resolves the registered per-call cubit.
  final VideoCallCubit? cubit;

  @override
  State<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen>
    with WidgetsBindingObserver {
  late final VideoRoomController _controller =
      widget.controller ?? serviceLocator<VideoRoomController>();

  late final VideoCallCubit _cubit =
      widget.cubit ??
      serviceLocator<VideoCallCubit>(
        param1: (
          session: widget.session,
          token: widget.token,
          canEnd: widget.canEnd,
          controller: _controller,
        ),
        param2: null,
      );

  late final VideoParticipantsViewBuilder _participantsView =
      widget.participantsView ??
      serviceLocator<VideoParticipantsViewBuilder>(
        param1: _controller,
        param2: null,
      );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_cubit.connect());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    // The cubit is per-call even when injected for tests: unmount must always
    // release the room (the original screen tore down in dispose).
    unawaited(_cubit.close());
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _cubit.handleLifecycle(state);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return BlocProvider<VideoCallCubit>.value(
      value: _cubit,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) {
          if (!didPop) {
            unawaited(_cubit.leave());
          }
        },
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: Text(l10n.videoSessionTitle),
          ),
          body: SafeArea(
            child: BlocBuilder<VideoCallCubit, VideoCallState>(
              builder: (BuildContext context, VideoCallState state) =>
                  _body(l10n, state),
            ),
          ),
        ),
      ),
    );
  }

  Widget _body(AppLocalizations l10n, VideoCallState state) {
    switch (state.status) {
      case VideoCallStatus.connecting:
      case VideoCallStatus.leaving:
        return _connectingBody(l10n, state);
      case VideoCallStatus.failed:
        return _failedBody(l10n, state);
      case VideoCallStatus.connected:
        return _connectedBody(l10n, state);
    }
  }

  Widget _connectingBody(AppLocalizations l10n, VideoCallState state) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const CircularProgressIndicator(),
          const SizedBox(height: LegalHubTheme.spaceMd),
          Text(l10n.videoCallConnecting),
          const SizedBox(height: LegalHubTheme.spaceSm),
          TextButton(
            onPressed: state.status == VideoCallStatus.leaving
                ? null
                : _cubit.leave,
            child: Text(l10n.videoLeave),
          ),
        ],
      ),
    );
  }

  Widget _failedBody(AppLocalizations l10n, VideoCallState state) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(l10n.videoCallFailed),
          const SizedBox(height: LegalHubTheme.spaceMd),
          FilledButton(onPressed: _cubit.retry, child: Text(l10n.retry)),
          const SizedBox(height: LegalHubTheme.spaceSm),
          TextButton(
            onPressed: state.status == VideoCallStatus.leaving
                ? null
                : _cubit.leave,
            child: Text(l10n.videoLeave),
          ),
        ],
      ),
    );
  }

  Widget _connectedBody(AppLocalizations l10n, VideoCallState state) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Column(
      children: <Widget>[
        Expanded(
          child: CustomScrollView(
            slivers: <Widget>[
              if (state.mediaWarning)
                SliverPadding(
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    LegalHubTheme.marginMobile,
                    LegalHubTheme.marginMobile,
                    LegalHubTheme.marginMobile,
                    0,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsetsDirectional.only(
                        bottom: LegalHubTheme.spaceMd,
                      ),
                      child: Text(
                        l10n.videoCallMediaWarning,
                        style: TextStyle(color: scheme.error),
                      ),
                    ),
                  ),
                ),
              _participantsView.build(
                context,
                topPadding: state.mediaWarning ? 0 : LegalHubTheme.marginMobile,
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              LegalHubTheme.marginMobile,
              0,
              LegalHubTheme.marginMobile,
              LegalHubTheme.spaceMd,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                IconButton.filledTonal(
                  tooltip: state.microphoneOn
                      ? l10n.videoMicOn
                      : l10n.videoMicMuted,
                  onPressed: _cubit.toggleMicrophone,
                  icon: Icon(state.microphoneOn ? Icons.mic : Icons.mic_off),
                ),
                const SizedBox(width: LegalHubTheme.spaceLg),
                IconButton.filledTonal(
                  tooltip: state.cameraOn
                      ? l10n.videoCameraOn
                      : l10n.videoCameraOff,
                  onPressed: _cubit.toggleCamera,
                  icon: Icon(
                    state.cameraOn ? Icons.videocam : Icons.videocam_off,
                  ),
                ),
                const SizedBox(width: LegalHubTheme.spaceLg),
                FilledButton.icon(
                  onPressed: state.status == VideoCallStatus.leaving
                      ? null
                      : _cubit.leave,
                  style: FilledButton.styleFrom(
                    backgroundColor: scheme.error,
                    foregroundColor: scheme.onError,
                  ),
                  icon: const Icon(Icons.call_end),
                  label: Text(l10n.videoLeave),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
