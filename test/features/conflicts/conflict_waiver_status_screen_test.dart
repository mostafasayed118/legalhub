import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_waiver_status_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('ConflictWaiverStatusScreen (W1)', () {
    testWidgets('lists the five waivers with status chips', (tester) async {
      await pumpApp(tester, home: const ConflictWaiverStatusScreen());

      expect(find.text('Conflict Waiver Status'), findsOneWidget);
      for (final String entity in <String>[
        'Vanguard Logistics Corp',
        'Nova Capital Partners',
        'TechNexus Corp',
        'Meridian Shipping',
        'Atlas Energy Group',
      ]) {
        expect(find.text(entity), findsOneWidget);
      }
      expect(find.text('Showing 5 of 5 active waivers'), findsOneWidget);
      expect(find.textContaining('VLG-2023-045'), findsOneWidget);
      expect(find.textContaining('Corporate Litigation'), findsOneWidget);
    });

    testWidgets('the status filter narrows the list and the count', (
      tester,
    ) async {
      await pumpApp(tester, home: const ConflictWaiverStatusScreen());

      await tester.tap(find.widgetWithText(FilterChip, 'Approved'));
      await tester.pumpAndSettle();

      expect(find.text('Nova Capital Partners'), findsOneWidget);
      expect(find.text('Atlas Energy Group'), findsOneWidget);
      expect(find.text('Vanguard Logistics Corp'), findsNothing);
      expect(find.text('Showing 2 of 5 active waivers'), findsOneWidget);
    });

    testWidgets('an action-required row shows its last action date', (
      tester,
    ) async {
      await pumpApp(tester, home: const ConflictWaiverStatusScreen());

      await tester.tap(find.widgetWithText(FilterChip, 'Action Required'));
      await tester.pumpAndSettle();

      expect(find.text('TechNexus Corp'), findsOneWidget);
      expect(find.textContaining('Last action:'), findsOneWidget);
      expect(find.textContaining('Submitted:'), findsNothing);
    });

    testWidgets('renders the local-only demo note', (tester) async {
      await pumpApp(tester, home: const ConflictWaiverStatusScreen());

      expect(
        find.text('Demo data — waiver requests are local-only.'),
        findsOneWidget,
      );
    });

    testWidgets('an empty gateway renders the empty copy', (tester) async {
      await pumpWithGateway(tester, _EmptyWaiverGateway());

      expect(find.text('No waivers match this filter.'), findsOneWidget);
    });

    testWidgets('a failing gateway renders the error and retry', (
      tester,
    ) async {
      await pumpWithGateway(tester, _ThrowingWaiverGateway());

      expect(find.text('Could not load conflict waivers.'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
    });
  });
}

Future<void> pumpWithGateway(
  WidgetTester tester,
  ConflictWaiverGateway gateway,
) {
  return pumpApp(
    tester,
    home: const ConflictWaiverStatusScreen(),
    configure: false,
    setUp: () async {
      await resetServiceLocator();
      serviceLocator.registerLazySingleton<ConflictWaiverGateway>(
        () => gateway,
      );
    },
  );
}

class _EmptyWaiverGateway implements ConflictWaiverGateway {
  @override
  Future<List<ConflictWaiver>> list() async => const <ConflictWaiver>[];

  @override
  Future<ConflictWaiver> request(ConflictWaiverDraft draft) async =>
      throw UnimplementedError();

  @override
  Future<ConflictWaiver?> find(String id) async => null;

  @override
  Future<ConflictWaiver?> decide(String id, {required bool approve}) async =>
      null;
}

class _ThrowingWaiverGateway implements ConflictWaiverGateway {
  @override
  Future<List<ConflictWaiver>> list() async => throw Exception('provider down');

  @override
  Future<ConflictWaiver> request(ConflictWaiverDraft draft) async =>
      throw UnimplementedError();

  @override
  Future<ConflictWaiver?> find(String id) async => null;

  @override
  Future<ConflictWaiver?> decide(String id, {required bool approve}) async =>
      null;
}
