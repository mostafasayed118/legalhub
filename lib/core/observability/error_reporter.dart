import 'dart:async';

import 'package:flutter/foundation.dart';

import 'package:legalhub/core/errors/app_error.dart';

import 'error_transport_stub.dart'
    if (dart.library.io) 'error_transport_io.dart'
    as transport_impl;

/// Transports one redacted diagnostics payload to a remote endpoint.
///
/// Implementations throw on failure; [RemoteErrorReporter] swallows every
/// throw, so a transport can stay deliberately simple.
typedef ErrorTransport =
    Future<void> Function(Uri endpoint, Map<String, Object?> payload);

abstract interface class ErrorReporter {
  /// Reports [error] to this sink.
  ///
  /// [stackTrace] and [contextTag] are optional diagnostics carried
  /// alongside the error (LH-AUD-001): callers that only have an
  /// [AppError] keep the original one-argument call. [contextTag] is a
  /// stable, never-localized site label (finding ID + feature), so a
  /// remote sink can group reports without parsing messages.
  Future<void> report(
    AppError error, {
    StackTrace? stackTrace,
    String? contextTag,
  });
}

/// Removes common credential/PII-shaped values before diagnostics are stored.
class Redactor {
  Redactor._();

  static const Set<String> _sensitiveKeys = <String>{
    'password',
    'new_password',
    'newpassword',
    'otp',
    'token',
    'access_token',
    'refresh_token',
    'authorization',
    'secret',
    'anon_key',
    'api_key',
    'supabase_url',
    'supabase_anon_key',
    'service_role',
    'pass',
    'pwd',
    'email',
    'phone',
    // Identity and matter/document metadata: a remote sink must never retain
    // a person's name or a privileged title verbatim.
    'name',
    'display_name',
    'title',
    'matter_title',
    'document_title',
    // Payments: provider handles/tokens and card data must never be retained
    // in diagnostics (PCI surface stays structural).
    'payment_token',
    'checkout_url',
    'provider_order_id',
    'provider_transaction_id',
    'hmac',
    'pan',
    'cvv',
    'card_number',
  };

  static final RegExp _emailPattern = RegExp(r'[\w.+-]+@[\w.-]+\.[A-Za-z]{2,}');
  static final RegExp _bearerPattern = RegExp(
    r'Bearer\s+\S+',
    caseSensitive: false,
  );
  // E.164-ish (`+20 100 123 4567`, `+1-555-123-4567`) and local numbers with
  // separators (`0100 123 4567`, `(555) 123-4567`). Requiring either a `+`
  // country prefix or separators keeps bare ids/dates from being swallowed.
  static final RegExp _phonePattern = RegExp(
    r'(?<![\w.])'
    r'(?:'
    r'\+\d{1,3}[\s.-]?\(?\d{1,4}\)?(?:[\s.-]?\d){5,12}'
    r'|'
    r'\(?\d{2,4}\)?[\s.-]\d{2,4}[\s.-]\d{3,4}'
    r')'
    r'(?![\w.])',
  );

  static Map<String, Object?> map(Map<String, Object?> input) =>
      <String, Object?>{
        for (final MapEntry<String, Object?> entry in input.entries)
          entry.key: _value(entry.key, entry.value),
      };

  static Object? _value(String key, Object? value) {
    if (_sensitiveKeys.contains(key.toLowerCase())) {
      return '[REDACTED]';
    }
    if (value is String) {
      return value
          .replaceAll(_emailPattern, '[REDACTED_EMAIL]')
          .replaceAll(_bearerPattern, 'Bearer [REDACTED]')
          .replaceAll(_phonePattern, '[REDACTED_PHONE]');
    }
    if (value is Map) {
      return <String, Object?>{
        for (final MapEntry<dynamic, dynamic> entry in value.entries)
          '${entry.key}': _value('${entry.key}', entry.value),
      };
    }
    if (value is List) {
      return value
          .map((dynamic item) => item is Map ? _value('', item) : item)
          .toList();
    }
    return value;
  }
}

const int _maxStackLength = 2000;
const int _maxTechnicalLength = 500;

String _clip(String value, int limit) =>
    value.length <= limit ? value : '${value.substring(0, limit)}…';

String _describe(Object error) {
  try {
    return error.toString();
  } on Object {
    return error.runtimeType.toString();
  }
}

/// The clipped, pattern-redacted stack rendering carried by every sink.
String _redactedStack(StackTrace stackTrace) {
  final String clipped = _clip(stackTrace.toString(), _maxStackLength);
  return Redactor.map(<String, Object?>{'stack': clipped})['stack']! as String;
}

/// The redacted payload every sink stores/sends: the [AppError] log map
/// plus the optional tag/stack fields (absent when not provided, so the
/// legacy shapes stay byte-identical for existing consumers).
Map<String, Object?> _payloadFor(
  AppError error, {
  StackTrace? stackTrace,
  String? contextTag,
}) {
  final Map<String, Object?> payload = Redactor.map(error.toLogMap());
  if (contextTag != null) {
    payload['context_tag'] = contextTag;
  }
  if (stackTrace != null) {
    payload['stack'] = _redactedStack(stackTrace);
  }
  return payload;
}

class ConsoleErrorReporter implements ErrorReporter {
  ConsoleErrorReporter({void Function(String? message, {int? wrapWidth})? sink})
    : sink = sink ?? debugPrint;

  final void Function(String? message, {int? wrapWidth}) sink;

  @override
  Future<void> report(
    AppError error, {
    StackTrace? stackTrace,
    String? contextTag,
  }) async {
    // Keep diagnostics limited to the sanitized map. When no tag/stack is
    // supplied the line is exactly the historical one (LH-AUD-001 seam);
    // otherwise the tag and clipped stack are appended for triage.
    final StringBuffer line = StringBuffer(
      'LegalHub error: ${Redactor.map(error.toLogMap())}',
    );
    if (contextTag != null) {
      line.write(' [$contextTag]');
    }
    if (stackTrace != null) {
      line.write('\n${_redactedStack(stackTrace)}');
    }
    sink(line.toString());
  }
}

/// Fans one report out to several delegates (R7, 2026-09-24).
///
/// The remote-sink seam for launch: production injects
/// `CompositeErrorReporter([ConsoleErrorReporter(), RemoteErrorReporter(...)])`
/// (see [buildErrorReporter]) without touching call sites. Every delegate
/// MUST keep [Redactor] on its own write path (as [ConsoleErrorReporter]
/// and [InMemoryErrorReporter] do) — a delegate that logs
/// `error.toLogMap()` raw violates the redaction contract. Best-effort
/// fan-out: one delegate's failure never blocks the others.
class CompositeErrorReporter implements ErrorReporter {
  CompositeErrorReporter(this._delegates);

  final List<ErrorReporter> _delegates;

  @override
  Future<void> report(
    AppError error, {
    StackTrace? stackTrace,
    String? contextTag,
  }) async {
    for (final ErrorReporter delegate in _delegates) {
      try {
        await delegate.report(
          error,
          stackTrace: stackTrace,
          contextTag: contextTag,
        );
      } on Object {
        // Best-effort: a failing sink must not break error reporting.
      }
    }
  }
}

class InMemoryErrorReporter implements ErrorReporter {
  final List<Map<String, Object?>> reports = <Map<String, Object?>>[];

  @override
  Future<void> report(
    AppError error, {
    StackTrace? stackTrace,
    String? contextTag,
  }) async {
    reports.add(
      _payloadFor(error, stackTrace: stackTrace, contextTag: contextTag),
    );
  }
}

/// Config-gated remote diagnostics sink (LH-AUD-001).
///
/// Sends the redacted payload as a JSON POST to the owner-supplied
/// [endpoint] via [transport]. The endpoint comes from the existing
/// build-time env configuration (`ERROR_REPORTING_URL`, read in
/// `service_locator_core.dart`); no endpoint, account or credential is
/// invented in source, and no auth header is fabricated — the owner's
/// ingestion endpoint decides its own contract. DI only constructs this
/// reporter when the env value is non-empty (see [buildErrorReporter]),
/// so unconfigured builds stay console-only and fail closed. Every
/// transport failure is swallowed: reporting must never break the caller.
///
/// Full closure still needs the owner's provider/DSN decision (see
/// `crash_boundary.dart`); this is the provider-agnostic slot the chosen
/// sink plugs into.
class RemoteErrorReporter implements ErrorReporter {
  RemoteErrorReporter({required this.endpoint, required this.transport});

  /// Owner-configured ingestion URL (never hardcoded).
  final Uri endpoint;

  /// Sends one redacted payload; throws on failure (swallowed here).
  final ErrorTransport transport;

  @override
  Future<void> report(
    AppError error, {
    StackTrace? stackTrace,
    String? contextTag,
  }) async {
    try {
      await transport(
        endpoint,
        _payloadFor(error, stackTrace: stackTrace, contextTag: contextTag),
      );
    } on Object {
      // Best-effort: a diagnostics failure must never break the caller.
    }
  }
}

/// Builds the production [ErrorReporter] for the configured [endpoint].
///
/// Empty endpoint (the default in source, tests and env-less runs) keeps
/// today's console-only behavior. A non-empty endpoint wraps the console
/// reporter with a [RemoteErrorReporter]; [transport] defaults to the
/// platform HTTP transport (inert on web — see `error_transport_stub.dart`).
ErrorReporter buildErrorReporter({
  String endpoint = '',
  ErrorTransport? transport,
  void Function(String? message, {int? wrapWidth})? consoleSink,
}) {
  final ConsoleErrorReporter console = ConsoleErrorReporter(sink: consoleSink);
  if (endpoint.isEmpty) {
    return console;
  }
  return CompositeErrorReporter(<ErrorReporter>[
    console,
    RemoteErrorReporter(
      endpoint: Uri.parse(endpoint),
      transport: transport ?? transport_impl.defaultErrorTransport,
    ),
  ]);
}

/// Reports a caught [error] with its original [stackTrace] (LH-AUD-011).
///
/// The best-effort funnel for `catch` sites that already land on a
/// declared failure arm: the user-facing state those sites build is
/// untouched, while the original exception (as a clipped, sink-redacted
/// `technicalMessage`), its stack and the stable [contextTag] reach the
/// reporter. Null reporter (DI not configured) is a no-op, and every
/// reporter failure — sync throw or failed future — is swallowed, so
/// reporting can never break the failure arm that called it.
void reportCaughtError(
  ErrorReporter? reporter,
  Object error,
  StackTrace stackTrace, {
  required String code,
  required String userMessage,
  required String contextTag,
}) {
  if (reporter == null) {
    return;
  }
  try {
    final AppError appError = AppError(
      code: code,
      userMessage: userMessage,
      technicalMessage: _clip(_describe(error), _maxTechnicalLength),
    );
    unawaited(
      reporter
          .report(appError, stackTrace: stackTrace, contextTag: contextTag)
          .catchError((Object _) {}),
    );
  } on Object {
    // Reporting is best-effort; the caller's failure arm still runs.
  }
}
