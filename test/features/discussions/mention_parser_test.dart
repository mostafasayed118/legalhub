import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/features/discussions/domain/mention_parser.dart';

/// W3 parser table: longest-first, case-insensitive, word-boundary guarded,
/// non-overlapping. Each row pins one rejection the renderer must not make.
void main() {
  group('findMentionSpans', () {
    test('matches a roster name at a word boundary', () {
      final List<MentionSpan> spans = findMentionSpans(
        'Ping @Marcus Vance about the filing.',
        const <String>['Marcus Vance', 'Elena Rodriguez'],
      );

      expect(spans, <MentionSpan>[
        const MentionSpan(start: 5, end: 18, name: 'Marcus Vance'),
      ]);
    });

    test('is case-insensitive and keeps the roster spelling', () {
      final List<MentionSpan> spans = findMentionSpans(
        'cc @marcus vance',
        const <String>['Marcus Vance'],
      );

      expect(spans.single.name, 'Marcus Vance');
      expect(spans.single.start, 3);
      expect(spans.single.end, 16);
    });

    test('prefers the longest name (no prefix match inside a longer name)', () {
      final List<MentionSpan> spans = findMentionSpans(
        '@Ann Lee reviewed it.',
        const <String>['Ann', 'Ann Lee'],
      );

      expect(spans, <MentionSpan>[
        const MentionSpan(start: 0, end: 8, name: 'Ann Lee'),
      ]);
    });

    test('does not match a prefix of an unknown longer name', () {
      final List<MentionSpan> spans = findMentionSpans(
        '@Anna is not on the roster.',
        const <String>['Ann'],
      );

      expect(spans, isEmpty);
    });

    test('does not match mid-word (email shape)', () {
      final List<MentionSpan> spans = findMentionSpans(
        'mail@Ann.com',
        const <String>['Ann'],
      );

      expect(spans, isEmpty);
    });

    test('matches next to punctuation and across multiple mentions', () {
      final List<MentionSpan> spans = findMentionSpans(
        '(@Ann), then @Elena Rodriguez; done.',
        const <String>['Ann', 'Elena Rodriguez'],
      );

      expect(spans, <MentionSpan>[
        const MentionSpan(start: 1, end: 5, name: 'Ann'),
        const MentionSpan(start: 13, end: 29, name: 'Elena Rodriguez'),
      ]);
    });

    test('handles Arabic names with Arabic word boundaries', () {
      final List<MentionSpan> spans = findMentionSpans(
        'راجع @أحمد، ثم @أحمدي',
        const <String>['أحمد'],
      );

      // '@أحمد،' matches; '@أحمدي' does not (the trailing ي continues the
      // word, so the shorter roster name cannot match inside it).
      expect(spans, <MentionSpan>[
        const MentionSpan(start: 5, end: 10, name: 'أحمد'),
      ]);
    });

    test('a duplicated participant yields one span', () {
      final List<MentionSpan> spans = findMentionSpans(
        '@Ann hello',
        const <String>['Ann', 'Ann'],
      );

      expect(spans, hasLength(1));
    });

    test('a name with case variants is matched once per occurrence', () {
      final List<MentionSpan> spans = findMentionSpans(
        '@Ann and @ANN',
        const <String>['Ann'],
      );

      expect(spans, hasLength(2));
      expect(spans.every((MentionSpan span) => span.name == 'Ann'), isTrue);
    });

    test('empty bodies, empty rosters and blank names are ignored', () {
      expect(findMentionSpans('', const <String>['Ann']), isEmpty);
      expect(findMentionSpans('@Ann', const <String>[]), isEmpty);
      expect(findMentionSpans('@Ann', const <String>['', '  ']), isEmpty);
    });

    test('a lone @ or an unrostered handle is not a mention', () {
      expect(findMentionSpans('@ nobody', const <String>['Ann']), isEmpty);
      expect(findMentionSpans('@Unknown', const <String>['Ann']), isEmpty);
    });
  });
}
