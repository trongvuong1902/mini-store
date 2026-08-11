import 'package:flutter_test/flutter_test.dart';
import 'package:owner_storage/core/error/app_failure.dart';
import 'package:owner_storage/features/sales/domain/usecases/sell_product.dart';

import '../../support/fake_repositories.dart';
import '../../support/fixtures.dart';

void main() {
  late FakeProductRepository products;
  late FakeSaleRepository sales;
  late SellProductUseCase sellProduct;

  final soldAt = DateTime(2026, 8, 7, 12);
  final cola = aProduct(sellPrice: 15000);
  final batch = aBatch(buyPrice: 10000, quantity: 12);

  setUp(() {
    products = FakeProductRepository(product: cola, batches: [batch]);
    sales = FakeSaleRepository();
    sellProduct = SellProductUseCase(products, sales, now: () => soldAt);
  });

  test('sells at the product list price when no override is given', () async {
    final sale = await sellProduct(product: cola, batch: batch, quantity: 2);

    expect(sale.sellPrice, 15000);
    expect(sale.buyPrice, 10000, reason: 'cost comes from the batch');
    expect(sale.total, 30000);
    expect(sale.profit, 10000);
    expect(products.stock, 10);
  });

  test('records which batch the units came from', () async {
    final sale = await sellProduct(product: cola, batch: batch);

    expect(
      sale.batchId,
      batch.id,
      reason: 'undo has to put the units back where they came from',
    );
  });

  test('records the overridden price rather than the list price', () async {
    final sale = await sellProduct(
      product: cola,
      batch: batch,
      quantity: 3,
      unitPrice: 12000,
    );

    expect(sale.sellPrice, 12000);
    expect(sale.total, 36000);
    expect(sale.profit, 6000, reason: '3 × (12.000 - 10.000)');
  });

  test('a discount never reprices the product', () async {
    await sellProduct(product: cola, batch: batch, unitPrice: 12000);

    expect(products.savedProducts, isEmpty);
    expect(products.product.sellPrice, 15000);
  });

  test('allows a giveaway at zero, recording the full loss', () async {
    final sale = await sellProduct(
      product: cola,
      batch: batch,
      quantity: 2,
      unitPrice: 0,
    );

    expect(sale.total, 0);
    expect(sale.profit, -20000);
    expect(products.stock, 10);
  });

  test('allows selling below cost', () async {
    final sale = await sellProduct(
      product: cola,
      batch: batch,
      unitPrice: 8000,
    );

    expect(sale.profit, -2000);
  });

  test('rejects a negative price', () async {
    await expectLater(
      sellProduct(product: cola, batch: batch, unitPrice: -1),
      throwsA(isA<UnknownFailure>()),
    );

    expect(products.stock, 12);
    expect(sales.recorded, isEmpty);
  });

  test('restores the stock when the sale cannot be recorded', () async {
    sales.failOnRecord = true;

    await expectLater(
      sellProduct(product: cola, batch: batch, quantity: 4),
      throwsA(isA<DatabaseFailure>()),
    );

    expect(
      products.stock,
      12,
      reason: 'the decrement is compensated so units are not lost',
    );
  });

  group('an unpriced product', () {
    setUp(() {
      products = FakeProductRepository(
        product: aProduct(sellPrice: null),
        batches: [batch],
      );
      sales = FakeSaleRepository();
      sellProduct = SellProductUseCase(products, sales, now: () => soldAt);
    });

    test('cannot be sold', () async {
      await expectLater(
        sellProduct(product: products.product, batch: batch),
        throwsA(isA<NotPricedFailure>()),
      );

      expect(sales.recorded, isEmpty);
    });

    test('leaves the stock untouched when refused', () async {
      await expectLater(
        sellProduct(product: products.product, batch: batch, quantity: 4),
        throwsA(isA<NotPricedFailure>()),
      );

      expect(
        products.stock,
        12,
        reason: 'the guard runs before the decrement, so nothing to compensate',
      );
    });

    test('cannot be sold even at an explicit price', () async {
      // Pricing is a decision about the product, made on its detail screen —
      // not something improvised at the till on the way past.
      await expectLater(
        sellProduct(
          product: products.product,
          batch: batch,
          unitPrice: 20000,
        ),
        throwsA(isA<NotPricedFailure>()),
      );

      expect(products.stock, 12);
      expect(sales.recorded, isEmpty);
    });
  });

  test('refuses to sell more units than the batch holds', () async {
    await expectLater(
      sellProduct(product: cola, batch: batch, quantity: 13),
      throwsA(isA<OutOfStockFailure>()),
    );

    expect(sales.recorded, isEmpty);
  });
}
