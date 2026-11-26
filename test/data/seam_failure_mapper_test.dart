import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/app_message_key.dart';
import 'package:legalhub/data/seam_failure_mapper.dart';

enum _Kind { denied, unavailable, unknown, other }

void main() {
  group('seam failure mapper (RED — Fix 3)', () {
    const Map<_Kind, FailureCopy> copies = <_Kind, FailureCopy>{
      _Kind.denied: (
        code: 'x_denied',
        userMessage: 'no permission',
        kind: AppErrorKind.denied,
        messageKey: null,
      ),
      _Kind.unavailable: (
        code: 'x_unavailable',
        userMessage: 'try later',
        kind: AppErrorKind.unavailable,
        messageKey: AppMessageKey.errUnableToLoadMattersPleaseTryAgain,
      ),
      _Kind.unknown: (
        code: 'x_failed',
        userMessage: 'failed',
        kind: AppErrorKind.unknown,
        messageKey: null,
      ),
    };
    const FailureCopy fallback = (
      code: 'x_failed',
      userMessage: 'failed',
      kind: AppErrorKind.unknown,
      messageKey: null,
    );

    test('maps every table entry to the exact AppError', () {
      for (final _Kind kind in <_Kind>[
        _Kind.denied,
        _Kind.unavailable,
        _Kind.unknown,
      ]) {
        final FailureCopy copy = copies[kind]!;
        final AppError error = appErrorFor(
          kind,
          copies,
          fallback: fallback,
          technicalMessage: 'tech',
        );
        expect(error.code, copy.code);
        expect(error.userMessage, copy.userMessage);
        expect(error.kind, copy.kind);
        expect(error.messageKey, copy.messageKey);
        expect(error.technicalMessage, 'tech');
      }
    });

    test('uses the fallback for an unmapped kind', () {
      final AppError error = appErrorFor(
        _Kind.other,
        copies,
        fallback: fallback,
      );
      expect(error.code, 'x_failed');
      expect(error.kind, AppErrorKind.unknown);
    });
  });
}
