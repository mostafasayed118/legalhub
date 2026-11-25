import 'package:equatable/equatable.dart';

/// The four call states the screen can render (Fix 1).
enum VideoCallStatus { connecting, connected, failed, leaving }

/// Immutable call state owned by [VideoCallCubit] — no widget setState flags.
class VideoCallState extends Equatable {
  const VideoCallState({
    this.status = VideoCallStatus.connecting,
    this.cameraOn = true,
    this.microphoneOn = true,
    this.mediaWarning = false,
  });

  final VideoCallStatus status;
  final bool cameraOn;
  final bool microphoneOn;
  final bool mediaWarning;

  VideoCallState copyWith({
    VideoCallStatus? status,
    bool? cameraOn,
    bool? microphoneOn,
    bool? mediaWarning,
  }) => VideoCallState(
    status: status ?? this.status,
    cameraOn: cameraOn ?? this.cameraOn,
    microphoneOn: microphoneOn ?? this.microphoneOn,
    mediaWarning: mediaWarning ?? this.mediaWarning,
  );

  @override
  List<Object?> get props => <Object?>[
    status,
    cameraOn,
    microphoneOn,
    mediaWarning,
  ];
}
