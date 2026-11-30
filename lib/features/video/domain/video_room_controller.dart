/// Provider-free room lifecycle seam for video calls.
///
/// The presentation layer owns no transport SDK: it drives a
/// [VideoRoomController] instead, and the LiveKit implementation lives in
/// `features/video/data/`. Kept deliberately free of `flutter`/`livekit`
/// imports so the domain layer stays platform-agnostic (Fix 1, audit 7.9).
abstract interface class VideoRoomController {
  /// Creates (if needed) and connects the room with a server-minted token.
  Future<void> connect(String url, String token);

  /// Applies local capture intent. Failures are surfaced to the caller so the
  /// cubit can render a media warning without treating it as a call failure.
  Future<void> setMedia({required bool camera, required bool microphone});

  /// Current capture state, read once after the initial enable.
  bool get cameraEnabled;

  bool get microphoneEnabled;

  /// Disconnects the local participant. Individually guarded by the cubit so a
  /// vanished connection never prevents disposal.
  Future<void> disconnect();

  /// Releases the room object. Called after [disconnect] on every exit path.
  Future<void> dispose();
}
