import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/discussions/presentation/discussion_thread_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('DiscussionThreadScreen', () {
    testWidgets('renders the header, posts, citation and flag', (tester) async {
      await pumpApp(
        tester,
        home: const DiscussionThreadScreen(threadId: 'discussion-1'),
        size: const Size(800, 1600),
      );

      // AppBar fallback when a deep link carries no title.
      expect(find.text('Discussion'), findsOneWidget);
      expect(find.text('Regulatory Compliance Audit'), findsOneWidget);
      expect(find.text('Matter #2024-082 · 4 participants'), findsOneWidget);
      expect(find.text('Oct 24, 2024'), findsOneWidget);
      expect(find.text('Marcus Vance'), findsOneWidget);
      expect(find.text('You'), findsOneWidget);
      expect(find.text('Elena Rodriguez'), findsOneWidget);
      expect(find.text('Exhibit_A_v2.pdf'), findsOneWidget);
      expect(find.text('SEC Rule 14a-8'), findsOneWidget);
      expect(find.text('Regulatory Filing Library'), findsOneWidget);
      expect(find.text('View full text'), findsOneWidget);
      expect(find.text('Flagged for review'), findsOneWidget);
      expect(
        find.text('Demo mode — messages stay in this session.'),
        findsOneWidget,
      );
    });

    testWidgets('the composer appends a local post', (tester) async {
      await pumpApp(
        tester,
        home: const DiscussionThreadScreen(threadId: 'discussion-1'),
        size: const Size(800, 1600),
      );

      await tester.enterText(find.byType(TextField), 'Local draft note');
      await tester.pump();
      await tester.tap(find.byIcon(Icons.send));
      await tester.pumpAndSettle();

      expect(find.text('Local draft note'), findsOneWidget);
    });

    testWidgets('the citation action renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const DiscussionThreadScreen(threadId: 'discussion-1'),
        size: const Size(800, 1600),
      );

      await tester.tap(find.text('View full text'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('an unknown thread renders the load error', (tester) async {
      await pumpApp(
        tester,
        home: const DiscussionThreadScreen(threadId: 'discussion-missing'),
        size: const Size(800, 1600),
      );

      expect(find.text('This discussion could not be loaded.'), findsOneWidget);
    });
  });
}
