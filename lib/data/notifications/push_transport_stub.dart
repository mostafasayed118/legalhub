/// Web fallback for the push-delivery transport.
///
/// dart:io is unavailable on web, so the default transport fails closed:
/// a configured endpoint simply never sends from a web build. The remote
/// delivery swallows this throw.
Future<void> defaultPushTransport(
  Uri endpoint,
  Map<String, Object?> payload,
) async {
  throw UnsupportedError(
    'Push delivery transport unavailable on this platform.',
  );
}
