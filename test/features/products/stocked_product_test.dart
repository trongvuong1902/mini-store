import 'package:flutter_test/flutter_test.dart';

import '../../support/fixtures.dart';

void main() {
  final older = aBatch(id: 1, buyPrice: 10000, quantity: 12);
  final newer = aBatch(
    id: 2,
    buyPrice: 11000,
    quantity: 8,
    inputDate: DateTime(2026, 8, 6),
  );

  test('sells the oldest batch first', () {
    final item = aStockedProduct(batches: [newer, older]);

    expect(item.batches.map((b) => b.id), [1, 2], reason: 'oldest first');
    expect(item.nextToSell?.id, older.id);
  });

  test('skips a depleted batch when choosing what sells next', () {
    final item = aStockedProduct(batches: [newer, older.copyWith(quantity: 0)]);

    expect(item.nextToSell?.id, newer.id);
  });

  test('falls back to the oldest batch when everything is empty', () {
    final item = aStockedProduct(
      batches: [newer.copyWith(quantity: 0), older.copyWith(quantity: 0)],
    );

    expect(item.nextToSell?.id, older.id);
    expect(item.isOutOfStock, isTrue);
    expect(item.averageBuyPrice, 0, reason: 'no divide by zero');
  });

  test('totals the stock across batches', () {
    final item = aStockedProduct(batches: [newer, older]);

    expect(item.totalQuantity, 20);
    expect(item.hasMultipleBatches, isTrue);
    expect(item.isLowStock, isFalse);
  });

  test('low stock is judged on the combined total, not one batch', () {
    final item = aStockedProduct(
      batches: [newer.copyWith(quantity: 2), older.copyWith(quantity: 2)],
    );

    expect(item.totalQuantity, 4);
    expect(item.isLowStock, isTrue);
  });

  group('averageBuyPrice', () {
    test('weights by the units still left', () {
      // 12 @ 10.000 + 8 @ 11.000 = 208.000 over 20 units.
      final item = aStockedProduct(batches: [newer, older]);

      expect(item.averageBuyPrice, 10400);
    });

    test('moves as the cheaper batch depletes', () {
      // Sell the old batch down to 4: (4×10.000 + 8×11.000) / 12.
      final item = aStockedProduct(
        batches: [newer, older.copyWith(quantity: 4)],
      );

      expect(item.averageBuyPrice, closeTo(10666.67, 0.01));
    });

    test('times the stock equals the inventory value exactly', () {
      final item = aStockedProduct(
        batches: [newer, older.copyWith(quantity: 4)],
      );

      expect(
        item.averageBuyPrice * item.totalQuantity,
        closeTo(item.inventoryValue, 0.000001),
        reason: 'this is what makes it agree with the dashboard',
      );
      expect(item.inventoryValue, 128000);
    });

    test('is zero rather than NaN when nothing is left', () {
      final item = aStockedProduct(batches: [older.copyWith(quantity: 0)]);

      expect(item.averageBuyPrice, 0);
      expect(item.averageBuyPrice.isNaN, isFalse);
    });
  });

  test('potential figures use the single product sell price', () {
    final item = aStockedProduct(batches: [newer, older]);

    expect(item.potentialRevenue, 15000 * 20);
    expect(item.potentialProfit, 300000 - 208000);
  });

  group('unpriced', () {
    final item = aStockedProduct(
      product: aProduct(sellPrice: null),
      batches: [older],
    );

    test('is not priced and projects nothing', () {
      expect(item.isPriced, isFalse);
      expect(item.sellPrice, isNull);
      expect(item.potentialRevenue, 0);
      expect(
        item.potentialProfit,
        0,
        reason: 'stock awaiting a price is not evidence of losing money',
      );
    });

    test('reports no markup rather than -100 %', () {
      // The trap: markupPercent is stored and could still hold a value, and
      // deriving it against a zero price yields a plausible-looking -100.
      expect(item.markupPercent, isNull);
      expect(
        aStockedProduct(
          product: aProduct(sellPrice: null, markupPercent: 50),
          batches: [older],
        ).markupPercent,
        isNull,
        reason: 'a margin over a price nobody set is not a number',
      );
    });

    test('still counts as capital tied up', () {
      expect(item.inventoryValue, 120000);
      expect(item.averageBuyPrice, 10000);
    });
  });

  group('pricingBasis', () {
    test('is the average cost while there is stock', () {
      final item = aStockedProduct(batches: [newer, older]);

      expect(item.pricingBasis, item.averageBuyPrice);
      expect(item.pricingBasis, 10400);
    });

    test('falls back to the last batch bought once everything has sold', () {
      // averageBuyPrice is 0 here, which would leave the pricing dialog with
      // nothing to compute a percentage against.
      final item = aStockedProduct(
        batches: [older.copyWith(quantity: 0), newer.copyWith(quantity: 0)],
      );

      expect(item.averageBuyPrice, 0);
      expect(item.pricingBasis, 11000, reason: 'the newer batch cost 11.000');
    });

    test('is zero only when there are no batches at all', () {
      expect(aStockedProduct(batches: const []).pricingBasis, 0);
    });
  });

  test('matches on name or barcode', () {
    final item = aStockedProduct(batches: [older]);

    expect(item.matches('coca'), isTrue);
    expect(item.matches('8934673'), isTrue);
    expect(item.matches('pepsi'), isFalse);
  });
}
