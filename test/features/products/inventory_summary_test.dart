import 'package:flutter_test/flutter_test.dart';
import 'package:owner_storage/features/products/domain/entities/inventory_summary.dart';

import '../../support/fixtures.dart';

void main() {
  // 12 @ 10.000 bought, sold at 15.000.
  final priced = aStockedProduct(
    batches: [aBatch(buyPrice: 10000, quantity: 12)],
  );
  // 8 @ 11.000 bought, no price decided yet.
  final unpriced = aStockedProduct(
    product: aProduct(id: 2, barcode: '999', sellPrice: null),
    batches: [aBatch(id: 2, buyPrice: 11000, quantity: 8)],
  );

  test('is unchanged when everything is priced', () {
    final summary = InventorySummary.fromStock([priced]);

    expect(summary.totalProducts, 1);
    expect(summary.totalUnits, 12);
    expect(summary.inventoryValue, 120000);
    expect(summary.potentialRevenue, 180000);
    expect(summary.potentialProfit, 60000);
    expect(summary.unpricedCount, 0);
    expect(summary.hasUnpriced, isFalse);
  });

  group('with an unpriced product', () {
    final summary = InventorySummary.fromStock([priced, unpriced]);

    test('its stock still counts as capital tied up', () {
      expect(summary.totalUnits, 20, reason: '12 priced plus 8 unpriced');
      expect(
        summary.inventoryValue,
        120000 + 88000,
        reason: 'money is spent whether or not a price has been set',
      );
    });

    test('it contributes no revenue', () {
      expect(
        summary.potentialRevenue,
        180000,
        reason: 'only the priced product can project a sale',
      );
    });

    test('it does not drag profit down', () {
      // The bug this guards: potentialRevenue - inventoryValue would be
      // 180.000 - 208.000 = -28.000, reporting a loss for merely scanning
      // stock in. Profit is measured over the priced subset alone.
      expect(summary.potentialProfit, 60000);
      expect(summary.potentialProfit, isPositive);
    });

    test('it is counted so the figures can say what they exclude', () {
      expect(summary.unpricedCount, 1);
      expect(summary.hasUnpriced, isTrue);
    });
  });

  test('an out-of-stock unpriced product is still counted', () {
    final summary = InventorySummary.fromStock([
      aStockedProduct(
        product: aProduct(sellPrice: null),
        batches: [aBatch(buyPrice: 10000, quantity: 0)],
      ),
    ]);

    expect(summary.unpricedCount, 1);
    expect(summary.inventoryValue, 0);
    expect(summary.potentialProfit, 0);
  });

  test('an empty inventory is all zeros', () {
    expect(InventorySummary.fromStock(const []), InventorySummary.empty);
  });
}
