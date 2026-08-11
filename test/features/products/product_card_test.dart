import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:owner_storage/features/products/domain/entities/stocked_product.dart';
import 'package:owner_storage/features/products/presentation/widgets/product_card.dart';
import 'package:owner_storage/l10n/gen/app_localizations.dart';

import '../../support/fixtures.dart';
import '../../support/test_dependencies.dart';

void main() {
  setUp(registerTestDependencies);
  tearDown(resetTestDependencies);

  StockedProduct product({int quantity = 12}) =>
      aStockedProduct(batches: [aBatch(quantity: quantity)]);

  Future<void> pumpCard(
    WidgetTester tester, {
    required StockedProduct item,
    VoidCallback? onSell,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ProductCard(item: item, onTap: () {}, onSell: onSell ?? () {}),
        ),
      ),
    );
  }

  testWidgets('shows the name, the selling price and the stock', (
    tester,
  ) async {
    await pumpCard(tester, item: product());

    expect(find.text('Coca-Cola 330ml'), findsOneWidget);
    expect(find.text(_dong().format(15000)), findsOneWidget);
    expect(find.text('Qty 12'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Selling'), findsOneWidget);
  });

  group('unpriced', () {
    StockedProduct unpriced({int quantity = 12}) => aStockedProduct(
      product: aProduct(sellPrice: null),
      batches: [aBatch(quantity: quantity)],
    );

    testWidgets('says so instead of showing 0 ₫', (tester) async {
      await pumpCard(tester, item: unpriced());

      expect(find.text('Not priced'), findsOneWidget);
      expect(
        find.text(_dong().format(0)),
        findsNothing,
        reason: '0 ₫ would read as free rather than undecided',
      );
    });

    testWidgets('cannot be sold', (tester) async {
      await pumpCard(tester, item: unpriced());

      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Selling'),
            )
            .onPressed,
        isNull,
      );
    });

    testWidgets('is still sellable once priced', (tester) async {
      await pumpCard(tester, item: product());

      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Selling'),
            )
            .onPressed,
        isNotNull,
      );
    });
  });

  testWidgets('does not show the barcode', (tester) async {
    await pumpCard(tester, item: product());

    expect(find.text('8934673001234'), findsNothing);
    expect(find.byIcon(Icons.qr_code_2), findsNothing);
  });

  testWidgets('does not show the buy price', (tester) async {
    await pumpCard(tester, item: product());

    expect(
      find.text(_dong().format(10000)),
      findsNothing,
      reason: 'the buy price belongs to the sell dialog now',
    );
    expect(find.text('Buy'), findsNothing);
  });

  testWidgets('still flags low stock', (tester) async {
    await pumpCard(tester, item: product(quantity: 3));

    expect(find.text('Low stock'), findsOneWidget);
    expect(find.text('Qty 3'), findsOneWidget);
  });

  testWidgets('disables selling when out of stock', (tester) async {
    await pumpCard(tester, item: product(quantity: 0));

    expect(find.text('Out of stock'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Selling'))
          .onPressed,
      isNull,
    );
  });

  testWidgets('fits a narrow row at a large text scale', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 640)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('vi'),
        builder: (context, child) => MediaQuery.withClampedTextScaling(
          minScaleFactor: 1.6,
          maxScaleFactor: 1.6,
          child: child!,
        ),
        home: Scaffold(
          body: ProductCard(
            item: product(quantity: 3),
            onTap: () {},
            onSell: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // A RenderFlex overflow would have thrown by now.
    expect(tester.takeException(), isNull);
    expect(find.byType(ProductCard), findsOneWidget);
  });
}

/// The đồng formatter the card renders with.
///
/// Built here rather than hardcoding the expected strings: the `vi_VN` currency
/// pattern separates the amount from the symbol with a non-breaking space.
NumberFormat _dong() =>
    NumberFormat.currency(locale: 'vi_VN', symbol: '₫', decimalDigits: 0);
