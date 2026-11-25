import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/features/video/domain/video_room_controller.dart';
import 'package:legalhub/features/video/presentation/video_participants_view.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:material_ui/material_ui.dart';

/// Connects a room created by [LiveKitVideoRoomController]. Injected by tests
/// so the pre-connect UI can be exercised without native WebRTC.
typedef VideoRoomConnector =
    Future<void> Function(Room room, String url, String token);

/// Tears a room down. Injected by tests in place of the real LiveKit calls.
typedef VideoRoomTeardown = Future<void> Function(Room room);

/// The call profile: 360p at 15fps, with adaptive stream and dynacast so
/// off-screen remote video and unused publisher layers stop consuming
/// bandwidth/CPU (audit 2026-10-27, F8).
RoomOptions videoRoomOptions() => const RoomOptions(
  adaptiveStream: true,
  dynacast: true,
  defaultCameraCaptureOptions: CameraCaptureOptions(
    params: VideoParametersPresets.h360_169,
    maxFrameRate: 15,
  ),
  defaultVideoPublishOptions: VideoPublishOptions(
    videoEncoding: VideoEncoding(maxBitrate: 450000, maxFramerate: 15),
  ),
);

Room _createRoom() => Room(roomOptions: videoRoomOptions());

Future<void> _connectRoom(Room room, String url, String token) =>
    room.connect(url, token);

/// Disconnects then disposes [room]. Both steps are individually guarded:
/// a connection that is already gone must not prevent the object release.
Future<void> teardownVideoRoom(Room room) async {
  try {
    await room.disconnect();
  } on Object {
    // The local connection is already gone; disposal must still run.
  }
  try {
    await room.dispose();
  } on Object {
    // A twice-disposed room is not a teardown failure.
  }
}

/// The ONLY production implementation that imports `livekit_client`.
/// Everything above the data boundary sees only [VideoRoomController].
class LiveKitVideoRoomController implements VideoRoomController {
  LiveKitVideoRoomController({
    Room Function()? roomFactory,
    this.connector,
    this.onTearDown,
  }) : _roomFactory = roomFactory ?? _createRoom;

  final Room Function() _roomFactory;
  final VideoRoomConnector? connector;
  final VideoRoomTeardown? onTearDown;

  Room? _room;

  /// The native room, visible only to the renderer in this same data file.
  Room get room => _room ??= _roomFactory();

  @override
  Future<void> connect(String url, String token) async {
    await (connector ?? _connectRoom)(room, url, token);
  }

  @override
  Future<void> setMedia({
    required bool camera,
    required bool microphone,
  }) async {
    final LocalParticipant? local = room.localParticipant;
    if (local == null) {
      return;
    }
    await local.setCameraEnabled(camera);
    await local.setMicrophoneEnabled(microphone);
  }

  @override
  bool get cameraEnabled => room.localParticipant?.isCameraEnabled() ?? false;

  @override
  bool get microphoneEnabled =>
      room.localParticipant?.isMicrophoneEnabled() ?? false;

  @override
  Future<void> disconnect() async {
    await room.disconnect();
  }

  @override
  Future<void> dispose() async {
    final VideoRoomTeardown? tearDown = onTearDown;
    if (tearDown != null) {
      await tearDown(room);
      return;
    }
    await room.dispose();
  }
}

/// Renders the room's participants without leaking LiveKit types to the
/// screen: the screen holds only [VideoParticipantsViewBuilder].
class LiveKitVideoParticipantsView implements VideoParticipantsViewBuilder {
  const LiveKitVideoParticipantsView(this._controller);

  final VideoRoomController _controller;

  /// DI builds the controller and its renderer from the same instance, so the
  /// narrow cast is contained entirely inside this provider-owned data file.
  Room get _room => (_controller as LiveKitVideoRoomController).room;

  @override
  Widget build(BuildContext context, {required double topPadding}) =>
      _ParticipantsGrid(room: _room, topPadding: topPadding);
}

/// The room-driven participant grid. Only this sliver listens to the room, so
/// a participant/track event rebuilds the tiles instead of the whole call
/// screen (the controls and app bar stay untouched).
class _ParticipantsGrid extends StatelessWidget {
  const _ParticipantsGrid({required this.room, required this.topPadding});

  final Room room;

  /// Zero when the media warning already supplies the gap above the grid.
  final double topPadding;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: room,
      builder: (BuildContext context, Widget? child) {
        final LocalParticipant? local = room.localParticipant;
        final List<Widget> tiles = <Widget>[
          if (local != null)
            _ParticipantTile(
              label: l10n.videoCallYou,
              track: _videoTrackOf(local),
              mirror: true,
            ),
          for (final RemoteParticipant remote in room.remoteParticipants.values)
            _ParticipantTile(
              label: remote.name.isEmpty ? remote.identity : remote.name,
              track: _videoTrackOf(remote),
            ),
        ];
        final Size viewport = MediaQuery.sizeOf(context);
        final bool landscape = viewport.width > viewport.height;
        final int columns = tiles.length <= 1
            ? 1
            : landscape
            ? (tiles.length >= 5 ? 3 : 2)
            : 2;
        return SliverPadding(
          padding: EdgeInsetsDirectional.fromSTEB(
            LegalHubTheme.marginMobile,
            topPadding,
            LegalHubTheme.marginMobile,
            LegalHubTheme.marginMobile,
          ),
          sliver: SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              childAspectRatio: landscape ? 16 / 9 : 3 / 4,
              mainAxisSpacing: LegalHubTheme.spaceSm,
              crossAxisSpacing: LegalHubTheme.spaceSm,
            ),
            itemCount: tiles.length,
            itemBuilder: (BuildContext context, int index) =>
                RepaintBoundary(child: tiles[index]),
          ),
        );
      },
    );
  }

  VideoTrack? _videoTrackOf<T extends TrackPublication<Track>>(
    Participant<T> participant,
  ) {
    for (final TrackPublication<Track> publication
        in participant.videoTrackPublications) {
      final Track? track = publication.track;
      if (track is VideoTrack && !publication.muted) {
        return track;
      }
    }
    return null;
  }
}

/// One participant tile: the live video track when published, otherwise an
/// initial avatar, with the display name pinned to the corner.
class _ParticipantTile extends StatelessWidget {
  const _ParticipantTile({
    required this.label,
    required this.track,
    this.mirror = false,
  });

  final String label;
  final VideoTrack? track;
  final bool mirror;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String initial = label.isEmpty ? '?' : label.substring(0, 1);
    return ClipRRect(
      borderRadius: BorderRadius.circular(LegalHubTheme.radiusXl),
      child: ColoredBox(
        color: scheme.surfaceContainerHighest,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            if (track != null)
              VideoTrackRenderer(
                track!,
                fit: VideoViewFit.cover,
                mirrorMode: mirror
                    ? VideoViewMirrorMode.mirror
                    : VideoViewMirrorMode.off,
              )
            else
              Center(
                child: CircleAvatar(
                  radius: 32,
                  backgroundColor: scheme.primaryContainer,
                  child: Text(
                    initial.toUpperCase(),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
            PositionedDirectional(
              start: LegalHubTheme.spaceSm,
              bottom: LegalHubTheme.spaceSm,
              end: LegalHubTheme.spaceSm,
              child: Container(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: LegalHubTheme.spaceSm,
                  vertical: LegalHubTheme.spaceXs,
                ),
                decoration: BoxDecoration(
                  color: scheme.surface.withValues(alpha: 0.82),
                  borderRadius: BorderRadius.circular(LegalHubTheme.radiusMd),
                ),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium?.copyWith(color: scheme.onSurface),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
