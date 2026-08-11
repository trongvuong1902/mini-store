import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:owner_storage/features/products/domain/entities/batch.dart';
import 'package:owner_storage/features/products/presentation/widgets/sell_product_dialog.dart';
import 'package:owner_storage/l10n/gen/app_localizations.dart';

import '../../support/fixtures.dart';
import '../../support/test_dependencies.dart';

void main() {
  setUp(registerTestDependencies);
  tearDown(resetTestDependencies);

  final batch = aBatch(buyPrice: 10000, quantity: 12);

  /// What the dialog last resolved to, recorded by [openDialog].
  SellRequest? resolved;

  /// The dialog's two fields, in the order they appear.
  Finder quantityField() => find.byType(TextField).first;
  Finder priceField() => find.byType(TextField).last;

  /// Pumps a host screen and opens the dialog on [batches] as one group.
  ///
  /// Defaults to the single-batch case, so the existing expectations keep
  /// describing a product with nothing to choose between.
  Future<void> openDialog(WidgetTester tester, {List<Batch>? batches}) async {
    resolved = null;
    final item = aStockedProduct(batches: batches ?? [batch]);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                resolved = await SellProductDialog.show(context, item: item);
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

  testWidgets('shows the detail the product row no longer carries', (
    tester,
  ) async {
    await openDialog(tester);

    final dong = _dong();

    expect(find.text('8934673001234'), findsOneWidget, reason: 'barcode');
    expect(find.text('Buy price'), findsOneWidget);
    expect(find.text(dong.format(10000)), findsOneWidget, reason: 'buy price');
    expect(find.text('List price'), findsOneWidget);
    expect(find.text('In stock'), findsOneWidget);
    expect(find.text('12'), findsOneWidget, reason: 'stock level');
  });

  testWidgets('opens at one unit and the product list price', (tester) async {
    await openDialog(tester);

    expect(find.text('1'), findsOneWidget);
    expect(find.text('Price per item'), findsOneWidget);
    expect(
      tester.widget<TextField>(priceField()).controller?.text,
      '15000',
      reason: 'the price is seeded from the product',
    );

    await tester.tap(find.widgetWithText(FilledButton, 'Selling'));
    await tester.pumpAndSettle();

    expect(find.byType(SellProductDialog), findsNothing);
    expect(resolved, (batch: batch, quantity: 1, unitPrice: 15000.0));
  });

  testWidgets('cancelling resolves to null rather than a sale', (tester) async {
    await openDialog(tester);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
    await tester.pumpAndSettle();

    expect(resolved, isNull);
  });

  testWidgets('an edited price is what the dialog resolves to', (tester) async {
    await openDialog(tester);

    await tester.enterText(priceField(), '12000');
    await tester.pump();
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    await tester.tap(find.widgetWithText(FilledButton, 'Selling'));
    await tester.pumpAndSettle();

    expect(resolved, (batch: batch, quantity: 2, unitPrice: 12000.0));
  });

  testWidgets('an edited price rescales the total and the profit', (
    tester,
  ) async {
    await openDialog(tester);

    await tester.enterText(priceField(), '12000');
    await tester.pump();
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    final dong = _dong();

    // 3 × 12.000 ₫ charged, on a 3 × 2.000 ₫ margin.
    expect(find.text(dong.format(36000)), findsOneWidget);
    expect(find.text('+${dong.format(6000)}'), findsOneWidget);
  });

  testWidgets('selling below cost is allowed and shows the loss in red', (
    tester,
  ) async {
    await openDialog(tester);

    await tester.enterText(priceField(), '8000');
    await tester.pump();

    final dong = _dong();
    final loss = find.text('-${dong.format(2000)}');
    expect(loss, findsOneWidget);

    final errorColor = Theme.of(
      tester.element(find.byType(SellProductDialog)),
    ).colorScheme.error;

    expect(
      tester.widget<Text>(loss).style?.color,
      errorColor,
      reason: 'a loss must read as one, matching the sale history',
    );
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Selling'))
          .onPressed,
      isNotNull,
      reason: "taking a loss is the user's call, not the app's",
    );
  });

  testWidgets('a giveaway at zero is allowed', (tester) async {
    await openDialog(tester);

    await tester.enterText(priceField(), '0');
    await tester.pump();

    final dong = _dong();
    expect(find.text(dong.format(0)), findsOneWidget);
    expect(find.text('-${dong.format(10000)}'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Selling'));
    await tester.pumpAndSettle();

    expect(resolved, (batch: batch, quantity: 1, unitPrice: 0.0));
  });

  testWidgets('an emptied price field disables selling', (tester) async {
    await openDialog(tester);

    await tester.enterText(priceField(), '');
    await tester.pump();

    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Selling'))
          .onPressed,
      isNull,
    );
  });

  testWidgets('the + button raises the quantity and the total', (tester) async {
    await openDialog(tester);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('3'), findsOneWidget);

    final dong = _dong();

    // 3 × 15.000 ₫ charged, on a 3 × 5.000 ₫ margin.
    expect(find.text(dong.format(45000)), findsOneWidget);
    expect(find.text('+${dong.format(15000)}'), findsOneWidget);
  });

  testWidgets('the - button stops at one', (tester) async {
    await openDialog(tester);

    expect(
      tester
          .widget<IconButton>(find.widgetWithIcon(IconButton, Icons.remove))
          .onPressed,
      isNull,
      reason: 'nothing below a single unit is sellable',
    );
  });

  testWidgets('a typed quantity above the stock disables selling', (
    tester,
  ) async {
    await openDialog(tester);

    await tester.enterText(quantityField(), '99');
    await tester.pump();

    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Selling'))
          .onPressed,
      isNull,
    );

    await tester.enterText(quantityField(), '12');
    await tester.pump();

    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Selling'))
          .onPressed,
      isNotNull,
      reason: 'selling the entire remaining stock is allowed',
    );
  });

  testWidgets('fits a small screen at a large text scale', (tester) async {
    // A short phone with accessibility text sizing — the case where three
    // controls and two summary rows stop fitting a non-scrolling dialog.
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery.withClampedTextScaling(
          minScaleFactor: 2.0,
          maxScaleFactor: 2.0,
          child: child!,
        ),
        home: Scaffold(
          body: SellProductDialog(item: aStockedProduct(batches: [batch])),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // A RenderFlex overflow would have thrown by now; assert the dialog is
    // actually on screen rather than silently absent.
    expect(find.byType(SellProductDialog), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('batches', () {
    /// An older, cheaper batch of the same barcode.
    final older = aBatch(
      id: 2,
      buyPrice: 8000,
      quantity: 4,
      inputDate: DateTime(2026, 7, 1),
    );

    testWidgets('no picker when there is nothing to choose', (tester) async {
      await openDialog(tester);

      expect(find.text('Which batch?'), findsNothing);
      expect(find.byType(RadioListTile<int>), findsNothing);
    });

    testWidgets('picker defaults to the oldest batch', (tester) async {
      await openDialog(tester, batches: [batch, older]);

      expect(find.text('Which batch?'), findsOneWidget);
      expect(find.byType(RadioListTile<int>), findsNWidgets(2));

      // The older batch sells first, so *its cost* drives the detail block.
      // The asking price belongs to the product, so it is the same whichever
      // batch is chosen.
      expect(find.text(_dong().format(8000)), findsOneWidget);
      expect(tester.widget<TextField>(priceField()).controller?.text, '15000');
    });

    testWidgets('choosing another batch re-seeds price and ceiling', (
      tester,
    ) async {
      await openDialog(tester, batches: [batch, older]);

      // Switch to the newer, dearer batch.
      await tester.tap(find.byType(RadioListTile<int>).last);
      await tester.pumpAndSettle();

      expect(
        tester.widget<TextField>(priceField()).controller?.text,
        '15000',
        reason: 'the asking price belongs to the product, not the batch',
      );
      expect(
        find.text(_dong().format(10000)),
        findsOneWidget,
        reason: 'but the cost shown follows the chosen batch',
      );

      // The older batch held 4; the newer one holds 12, so 12 must now pass.
      await tester.enterText(quantityField(), '12');
      await tester.pump();
      expect(
        tester
            .widget<FilledButton>(find.widgetWithText(FilledButton, 'Selling'))
            .onPressed,
        isNotNull,
      );
    });

    testWidgets('resolves to the batch that was chosen', (tester) async {
      await openDialog(tester, batches: [batch, older]);

      await tester.tap(find.widgetWithText(FilledButton, 'Selling'));
      await tester.pumpAndSettle();

      expect(
        resolved,
        (batch: older, quantity: 1, unitPrice: 15000.0),
        reason: 'the oldest batch is what FIFO sells, at the product price',
      );
    });

    testWidgets('a depleted batch cannot be chosen', (tester) async {
      final empty = older.copyWith(quantity: 0);
      await openDialog(tester, batches: [batch, empty]);

      final tiles = tester.widgetList<RadioListTile<int>>(
        find.byType(RadioListTile<int>),
      );
      expect(tiles.first.enabled, isFalse, reason: 'the empty batch is first');
      expect(
        find.text(_dong().format(10000)),
        findsOneWidget,
        reason: 'selling falls through to the batch that still has stock',
      );
    });
  });

  testWidgets('an emptied quantity field disables selling', (tester) async {
    await openDialog(tester);

    await tester.enterText(quantityField(), '');
    await tester.pump();

    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Selling'))
          .onPressed,
      isNull,
    );
  });
}

/// The đồng formatter the dialog renders with.
///
/// Built here rather than hardcoding the expected strings: the `vi_VN` currency
/// pattern separates the amount from the symbol with a non-breaking space, which
/// is invisible in a literal and makes for a baffling failure.
NumberFormat _dong() =>
    NumberFormat.currency(locale: 'vi_VN', symbol: '₫', decimalDigits: 0);
