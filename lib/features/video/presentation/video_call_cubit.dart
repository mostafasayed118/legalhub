import 'dart:async';

import 'package:flutter/widgets.dart' show AppLifecycleState;
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/features/video/domain/video_gateway.dart';
import 'package:legalhub/features/video/domain/video_room_controller.dart';
import 'package:legalhub/features/video/domain/video_session.dart';
import 'package:legalhub/features/video/domain/video_token.dart';
import 'video_call_state.dart';

/// Owns the in-call lifecycle: room connection, local media, gateway writes
/// and teardown. The screen only renders [VideoCallState] and forwards intent.
///
/// Teardown is exactly disconnect-then-dispose with each step individually
/// guarded (a connection already gone must not prevent object release).
class VideoCallCubit extends Cubit<VideoCallState> {
  VideoCallCubit({
    required this.controller,
    required this.gateway,
    required this.session,
    required this.token,
    this.canEnd = false,
  }) : super(const VideoCallState());

  final VideoRoomController controller;
  final VideoGateway gateway;
  final VideoSession session;
  final VideoToken token;
  final bool canEnd;

  bool _connecting = false;
  bool _tornDown = false;

  Future<void> connect() async {
    if (_connecting || _tornDown) {
      return;
    }
    _connecting = true;
    emit(
      state.copyWith(status: VideoCallStatus.connecting, mediaWarning: false),
    );
    try {
      await controller.connect(token.url, token.token);
    } on Object {
      await _teardown();
      if (isClosed) {
        return;
      }
      _connecting = false;
      emit(state.copyWith(status: VideoCallStatus.failed));
      return;
    }
    if (isClosed) {
      await _teardown();
      return;
    }
    _connecting = false;
    await _enableInitialMedia();
    if (isClosed) {
      return;
    }
    emit(
      state.copyWith(
        status: VideoCallStatus.connected,
        cameraOn: controller.cameraEnabled,
        microphoneOn: controller.microphoneEnabled,
      ),
    );
    if (session.status == VideoSessionStatus.scheduled) {
      try {
        await gateway.markLive(session.id);
      } on Object {
        // The server is the authority on the transition; a failed write must
        // not tear down a live media connection or invent a state change.
      }
    }
  }

  Future<void> retry() => connect();

  Future<void> _enableInitialMedia() async {
    try {
      await controller.setMedia(camera: true, microphone: true);
    } on Object {
      if (!isClosed) {
        emit(state.copyWith(mediaWarning: true));
      }
    }
  }

  Future<void> _setMedia({
    required bool camera,
    required bool microphone,
  }) async {
    try {
      await controller.setMedia(camera: camera, microphone: microphone);
    } on Object {
      // A room already tearing down must not turn a lifecycle event into a
      // call failure.
    }
  }

  Future<void> toggleMicrophone() async {
    if (state.status != VideoCallStatus.connected) {
      return;
    }
    final bool next = !state.microphoneOn;
    emit(state.copyWith(microphoneOn: next));
    await _setMedia(camera: state.cameraOn, microphone: next);
  }

  Future<void> toggleCamera() async {
    if (state.status != VideoCallStatus.connected) {
      return;
    }
    final bool next = !state.cameraOn;
    emit(state.copyWith(cameraOn: next));
    await _setMedia(camera: next, microphone: state.microphoneOn);
  }

  /// Forwards OS lifecycle from the screen's observer. The user's media intent
  /// is held in state and restored on resume; a pause never overwrites it.
  void handleLifecycle(AppLifecycleState lifecycle) {
    if (state.status != VideoCallStatus.connected) {
      return;
    }
    switch (lifecycle) {
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        unawaited(_setMedia(camera: false, microphone: false));
      case AppLifecycleState.resumed:
        unawaited(
          _setMedia(camera: state.cameraOn, microphone: state.microphoneOn),
        );
      case AppLifecycleState.detached:
        break;
    }
  }

  Future<void> leave() async {
    if (state.status == VideoCallStatus.leaving) {
      return;
    }
    emit(state.copyWith(status: VideoCallStatus.leaving));
    await _teardown();
    if (canEnd) {
      try {
        await gateway.end(session.id);
      } on Object {
        // The room is already released; a failed write cannot be retried here.
      }
    }
  }

  Future<void> _teardown() async {
    if (_tornDown) {
      return;
    }
    _tornDown = true;
    try {
      await controller.disconnect();
    } on Object {
      // The local connection is already gone; disposal must still run.
    }
    try {
      await controller.dispose();
    } on Object {
      // A twice-disposed room is not a teardown failure.
    }
  }

  @override
  Future<void> close() async {
    await _teardown();
    return super.close();
  }
}
