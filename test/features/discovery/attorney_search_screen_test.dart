import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/discovery/data/fake_attorney_gateway.dart';
import 'package:legalhub/features/discovery/domain/attorney.dart';
import 'package:legalhub/features/discovery/presentation/attorney_search_screen.dart';
import 'package:legalhub/features/discovery/presentation/discovery_cubit.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  Future<void> pumpSearch(WidgetTester tester) =>
      pumpApp(tester, home: const AttorneySearchScreen());

  group('attorney search surface (Phase 6 slice 6.1)', () {
    testWidgets('lists the synthetic attorneys from the fake gateway (AC-1)', (
      tester,
    ) async {
      await pumpSearch(tester);

      expect(find.text('Find an Attorney'), findsOneWidget);
      for (final Attorney attorney in FakeAttorneyGateway.syntheticAttorneys) {
        expect(find.text(attorney.name), findsOneWidget);
      }
      // Every row pairs the name with its practice area + locale.
      expect(find.text('Corporate · EN / AR'), findsWidgets);
    });

    testWidgets('filters by name as the user types (AC-2)', (tester) async {
      await pumpSearch(tester);

      await tester.enterText(find.byType(TextFormField), 'Layla');
      await tester.pumpAndSettle();

      expect(find.text('Layla Mansour'), findsOneWidget);
      expect(find.text('Omar Farouk'), findsNothing);
    });

    testWidgets('filters by practice area via the chip (AC-2)', (tester) async {
      await pumpSearch(tester);

      await tester.tap(find.widgetWithText(FilterChip, 'Civil'));
      await tester.pumpAndSettle();

      expect(find.text('Omar Farouk'), findsOneWidget);
      expect(find.text('Layla Mansour'), findsNothing);
      expect(find.text('Sara Khalil'), findsNothing);
    });

    testWidgets(
      'the local filter applies on the keystroke, before the 300ms server '
      'debounce (P-6)',
      (tester) async {
        await pumpSearch(tester);

        await tester.enterText(find.byType(TextFormField), 'Layla');
        await tester.pump();

        // buildWhen keeps the query in the rebuild set: the list is already
        // narrowed on this frame, with the debounced server read still pending.
        expect(find.text('Omar Farouk'), findsNothing);

        // Let the pending debounce fire so no timer outlives the test.
        await tester.pump(DiscoveryCubit.searchDebounce);
        await tester.pumpAndSettle();
      },
    );

    testWidgets(
      'an empty result set renders the localized empty state (AC-2)',
      (tester) async {
        await pumpSearch(tester);

        await tester.enterText(find.byType(TextFormField), 'zzz-nobody');
        await tester.pumpAndSettle();

        expect(find.text('No attorneys match your search.'), findsOneWidget);
        expect(find.text('Layla Mansour'), findsNothing);
      },
    );

    testWidgets('carries the local-only demo note (R1)', (tester) async {
      await pumpSearch(tester);

      // The synthetic list must never read as a real directory.
      expect(find.textContaining('synthetic profiles only'), findsOneWidget);
    });
  });
}
