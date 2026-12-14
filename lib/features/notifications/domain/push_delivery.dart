import 'notification.dart';

/// Transports one push-delivery payload to the owner-configured endpoint.
///
/// Implementations throw on failure; the remote delivery swallows every
/// throw, so a transport can stay deliberately simple (the
/// `ErrorTransport` precedent).
typedef PushTransport =
    Future<void> Function(Uri endpoint, Map<String, Object?> payload);

/// Push-delivery seam behind the notifications feature (LH-AUD-002).
///
/// The provider-agnostic slot the owner's chosen push provider plugs into:
/// [deliver] hands one redacted notification-metadata payload to the
/// transport. No provider SDK, credential, or endpoint is invented in
/// source — the endpoint comes from the existing build-time env
/// configuration (`PUSH_DELIVERY_URL`, read in `service_locator_features.dart`,
/// same dart-define family as `ERROR_REPORTING_URL`) and no auth header is
/// fabricated; the owner's ingestion endpoint decides its own contract.
///
/// Unconfigured builds register [NoopPushDelivery] (inert, fail-closed):
/// exactly today's behavior, where the app performs no push delivery at
/// all. Full closure still needs the owner's provider decision
/// (FCM/APNs/OneSignal/...); this seam is where that provider attaches.
abstract interface class PushDelivery {
  /// Whether a remote push endpoint is configured for this build.
  bool get isConfigured;

  /// Delivers [notification] to the configured push endpoint, if any.
  /// Best-effort: transport failures never escape to the caller.
  Future<void> deliver(Notification notification);
}

/// The unconfigured slot: inert and fail-closed, behaving exactly as
/// before the seam existed (no push delivery anywhere).
class NoopPushDelivery implements PushDelivery {
  const NoopPushDelivery();

  @override
  bool get isConfigured => false;

  @override
  Future<void> deliver(Notification notification) async {}
}
