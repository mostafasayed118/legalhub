import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// Default remote diagnostics transport: POSTs the redacted JSON payload
/// to the owner-configured endpoint. Throws on transport failure or a
/// non-2xx status; `RemoteErrorReporter` swallows every failure.
Future<void> defaultErrorTransport(
  Uri endpoint,
  Map<String, Object?> payload,
) async {
  final HttpClient client = HttpClient();
  try {
    final HttpClientRequest request = await client
        .postUrl(endpoint)
        .timeout(const Duration(seconds: 10));
    request.headers.contentType = ContentType.json;
    request.write(jsonEncode(payload));
    final HttpClientResponse response = await request.close().timeout(
      const Duration(seconds: 10),
    );
    await response.drain<void>();
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw StateError(
        'Error reporting endpoint returned ${response.statusCode}.',
      );
    }
  } finally {
    client.close(force: true);
  }
}
