/// Web fallback for the remote diagnostics transport.
///
/// dart:io is unavailable on web, so the default transport fails closed:
/// a configured endpoint simply never sends from a web build (the console
/// sink still fires). [RemoteErrorReporter] swallows this throw.
Future<void> defaultErrorTransport(
  Uri endpoint,
  Map<String, Object?> payload,
) async {
  throw UnsupportedError(
    'Remote error transport unavailable on this platform.',
  );
}
