import 'package:legalhub/features/notifications/domain/notification.dart';
import 'package:legalhub/features/notifications/domain/push_delivery.dart';

import 'push_transport_stub.dart'
    if (dart.library.io) 'push_transport_io.dart'
    as push_transport_impl;

/// Config-gated remote push delivery (LH-AUD-002).
///
/// Sends the redacted notification-metadata payload as a JSON POST to the
/// owner-supplied [endpoint] via [transport]. The endpoint comes from the
/// existing build-time env configuration (`PUSH_DELIVERY_URL`, read in
/// `service_locator_features.dart`); no endpoint, account or credential is
/// invented in source, and no auth header is fabricated — the owner's
/// ingestion endpoint decides its own contract. DI only constructs this
/// delivery when the env value is non-empty (see [buildPushDelivery]), so
/// unconfigured builds stay inert and fail closed. Every transport
/// failure is swallowed: delivery must never break the caller.
///
/// The payload carries metadata only (id, category, type, the synthetic
/// summary, server timestamp, read flag — the D-N3 posture): no user
/// identity ever crosses this boundary.
class RemotePushDelivery implements PushDelivery {
  RemotePushDelivery({required this.endpoint, required this.transport});

  /// Owner-configured delivery URL (never hardcoded).
  final Uri endpoint;

  /// Sends one payload; throws on failure (swallowed here).
  final PushTransport transport;

  @override
  bool get isConfigured => true;

  @override
  Future<void> deliver(Notification notification) async {
    try {
      await transport(endpoint, <String, Object?>{
        'notification_id': notification.id,
        'category': notification.category.name,
        'type': notification.type,
        'summary': notification.summary,
        'server_timestamp': notification.serverTimestamp
            .toUtc()
            .toIso8601String(),
        'is_read': notification.isRead,
      });
    } on Object {
      // Best-effort: a delivery failure must never break the caller.
    }
  }
}

/// Builds the production [PushDelivery] for the configured [endpoint].
///
/// Empty endpoint (the default in source, tests and env-less runs) keeps
/// today's behavior: the inert [NoopPushDelivery]. A non-empty endpoint
/// yields the [RemotePushDelivery]; [transport] defaults to the platform
/// HTTP transport (inert on web — see `push_transport_stub.dart`).
PushDelivery buildPushDelivery({
  String endpoint = '',
  PushTransport? transport,
}) {
  if (endpoint.isEmpty) {
    return const NoopPushDelivery();
  }
  return RemotePushDelivery(
    endpoint: Uri.parse(endpoint),
    transport: transport ?? push_transport_impl.defaultPushTransport,
  );
}
