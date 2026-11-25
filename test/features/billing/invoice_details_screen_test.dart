import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/billing/domain/payment_mode.dart';
import 'package:legalhub/features/billing/presentation/invoice_details_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  Future<void> pumpDetails(
    WidgetTester tester, {
    String invoiceId = 'invoice-1',
    PaymentMode mode = PaymentMode.disabled,
  }) => pumpApp(
    tester,
    home: InvoiceDetailsScreen(invoiceId: invoiceId),
    // configureDependencies registers the configured mode; override it with
    // the test's explicit mode after the locator is configured.
    setUp: resetServiceLocator,
    afterConfigure: () async {
      if (serviceLocator.isRegistered<PaymentMode>()) {
        await serviceLocator.unregister<PaymentMode>();
      }
      serviceLocator.registerSingleton<PaymentMode>(mode);
    },
  );

  testWidgets('renders the invoice metadata without card or payer data', (
    tester,
  ) async {
    await pumpDetails(tester);

    expect(find.text('Invoice details'), findsOneWidget);
    expect(find.text('INV-2026-0001'), findsOneWidget);
    expect(find.text('Amount'), findsOneWidget);
    expect(find.text('EGP 1250.00'), findsOneWidget);
    expect(find.text('Matter'), findsOneWidget);
    expect(find.text('Demo acquisition review'), findsOneWidget);
    expect(find.text('Issued'), findsWidgets);
    expect(find.text('Due'), findsOneWidget);
    // D-BI1: no card data / payer identity / billing address on the surface.
    expect(find.byIcon(Icons.credit_card), findsNothing);
    expect(find.textContaining('Card'), findsNothing);
    expect(find.textContaining('CVV'), findsNothing);
  });

  testWidgets('a paid invoice renders no pay action', (tester) async {
    await pumpDetails(tester, invoiceId: 'invoice-2', mode: PaymentMode.demo);
    expect(find.text('INV-2026-0002'), findsOneWidget);
    expect(find.text('Pay'), findsNothing);
  });

  testWidgets('an issued invoice shows the pay action when enabled', (
    tester,
  ) async {
    await pumpDetails(tester, mode: PaymentMode.demo);
    expect(find.text('Pay'), findsOneWidget);
  });

  testWidgets('unknown invoice renders the not-found state', (tester) async {
    await pumpDetails(tester, invoiceId: 'missing');
    expect(find.text('Invoice not found.'), findsOneWidget);
  });
}
