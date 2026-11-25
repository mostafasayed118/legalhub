import 'package:flutter/widgets.dart';

/// Provider-free renderer seam for the in-call participant grid.
///
/// The implementation lives in `features/video/data/` (the only place that
/// imports `livekit_client`); the screen depends on this interface alone.
abstract interface class VideoParticipantsViewBuilder {
  Widget build(BuildContext context, {required double topPadding});
}
