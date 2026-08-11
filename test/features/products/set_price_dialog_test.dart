import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:owner_storage/features/products/domain/entities/stocked_product.dart';
import 'package:owner_storage/features/products/presentation/widgets/set_price_dialog.dart';
import 'package:owner_storage/l10n/gen/app_localizations.dart';

import '../../support/fixtures.dart';
import '../../support/test_dependencies.dart';

void main() {
  setUp(registerTestDependencies);
  tearDown(resetTestDependencies);

  /// What the dialog last resolved to, recorded by [openDialog].
  PriceRequest? resolved;

  /// The dialog's two fields, in the order they appear.
  Finder markupField() => find.byType(TextField).first;
  Finder priceField() => find.byType(TextField).last;

  /// Pumps a host screen and opens the dialog on [item].
  ///
  /// Defaults to an unpriced product stocked at 10.000 — the case the dialog
  /// exists for.
  Future<void> openDialog(WidgetTester tester, {StockedProduct? item}) async {
    resolved = null;
    final subject =
        item ??
        aStockedProduct(
          product: aProduct(sellPrice: null),
          batches: [aBatch(buyPrice: 10000, quantity: 12)],
        );

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                resolved = await SetPriceDialog.show(context, item: subject);
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('opens empty for an unpriced product, showing the cost', (
    tester,
  ) async {
    await openDialog(tester);

    expect(find.text('Average cost'), findsOneWidget);
    expect(find.text(_dong().format(10000)), findsOneWidget);
    expect(tester.widget<TextField>(priceField()).controller?.text, '');
    expect(tester.widget<TextField>(markupField()).controller?.text, '');
  });

  testWidgets('a typed markup computes the price', (tester) async {
    await openDialog(tester);

    await tester.enterText(markupField(), '50');
    await tester.pump();

    expect(
      tester.widget<TextField>(priceField()).controller?.text,
      '15000',
      reason: '10.000 + 50 %',
    );
  });

  testWidgets('a typed price computes the markup', (tester) async {
    await openDialog(tester);

    await tester.enterText(priceField(), '12000');
    await tester.pump();

    expect(
      tester.widget<TextField>(markupField()).controller?.text,
      '20',
      reason: '2.000 over 10.000',
    );
  });

  testWidgets('resolves to both halves of the price', (tester) async {
    await openDialog(tester);

    await tester.enterText(markupField(), '50');
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();

    expect(resolved, (sellPrice: 15000.0, markupPercent: 50.0));
  });

  testWidgets('refuses a price at or below cost', (tester) async {
    await openDialog(tester);

    await tester.enterText(priceField(), '10000');
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();

    expect(
      find.text('Sell price must be greater than the buy price.'),
      findsOneWidget,
    );
    expect(resolved, isNull, reason: 'the dialog stays open');
  });

  testWidgets('refuses an empty price', (tester) async {
    await openDialog(tester);

    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();

    expect(find.text('Enter a valid number.'), findsOneWidget);
    expect(resolved, isNull);
  });

  testWidgets('cancelling resolves to null', (tester) async {
    await openDialog(tester);

    await tester.enterText(priceField(), '15000');
    await tester.pump();
    await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
    await tester.pumpAndSettle();

    expect(resolved, isNull);
  });

  testWidgets('an already priced product opens on its current price', (
    tester,
  ) async {
    await openDialog(
      tester,
      item: aStockedProduct(
        product: aProduct(sellPrice: 15000, markupPercent: 50),
        batches: [aBatch(buyPrice: 10000, quantity: 12)],
      ),
    );

    expect(tester.widget<TextField>(priceField()).controller?.text, '15000');
    expect(tester.widget<TextField>(markupField()).controller?.text, '50');
  });

  testWidgets('an out-of-stock product prices against its last batch', (
    tester,
  ) async {
    // averageBuyPrice is 0 here, so without the pricingBasis fallback the
    // markup field would silently do nothing.
    await openDialog(
      tester,
      item: aStockedProduct(
        product: aProduct(sellPrice: null),
        batches: [aBatch(buyPrice: 10000, quantity: 0)],
      ),
    );

    await tester.enterText(markupField(), '50');
    await tester.pump();

    expect(tester.widget<TextField>(priceField()).controller?.text, '15000');
  });
}

/// The đồng formatter the dialog renders with.
NumberFormat _dong() =>
    NumberFormat.currency(locale: 'vi_VN', symbol: '₫', decimalDigits: 0);
