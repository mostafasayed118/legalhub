import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/discussions/presentation/discussion_list_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('DiscussionListScreen', () {
    testWidgets('renders the design thread list', (tester) async {
      await pumpApp(
        tester,
        home: const DiscussionListScreen(),
        size: const Size(800, 1600),
      );

      expect(find.text('Discussions'), findsOneWidget);
      expect(find.text('Matter #2024-082'), findsOneWidget);
      expect(find.text('Matter #2023-115'), findsOneWidget);
      expect(find.text('Matter #2024-004'), findsOneWidget);
      expect(find.text('Regulatory Compliance Audit'), findsOneWidget);
      expect(find.text('M&A Intellectual Property'), findsOneWidget);
      expect(find.text('Labor Law Litigation'), findsOneWidget);
      expect(
        find.text(
          '@Marcus, can you verify the SEC filing deadlines for the Q3 report?',
        ),
        findsOneWidget,
      );
      expect(find.text('Oct 24, 2024'), findsNWidgets(2));
      expect(find.text('Oct 23, 2024'), findsOneWidget);
      expect(
        find.text(
          'Demo mode — synthetic discussion threads only. Nothing is sent or '
          'stored.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('New discussion renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const DiscussionListScreen(),
        size: const Size(800, 1600),
      );

      await tester.tap(find.byTooltip('New discussion'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('expanded windows render the list and transcript side by '
        'side, auto-selecting the first thread', (tester) async {
      await pumpApp(
        tester,
        home: const DiscussionListScreen(),
        size: const Size(1200, 1600),
      );
      await tester.pumpAndSettle();

      // Master list.
      expect(find.text('Labor Law Litigation'), findsOneWidget);
      // Detail pane: the first thread auto-selects once the list loads.
      expect(find.text('Matter #2024-082 · 4 participants'), findsOneWidget);
      expect(find.text('Marcus Vance'), findsOneWidget);
      expect(find.text('Exhibit_A_v2.pdf'), findsOneWidget);
    });

    testWidgets('expanded windows select a tapped thread in place', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const DiscussionListScreen(),
        size: const Size(1200, 1600),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('M&A Intellectual Property'));
      await tester.pumpAndSettle();

      expect(find.text('Matter #2023-115 · 3 participants'), findsOneWidget);
    });
  });
}
