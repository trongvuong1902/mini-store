import 'package:flutter_test/flutter_test.dart';
import 'package:owner_storage/core/error/app_failure.dart';
import 'package:owner_storage/features/sales/domain/entities/sale.dart';
import 'package:owner_storage/features/sales/domain/usecases/undo_sale.dart';

import '../../support/fake_repositories.dart';
import '../../support/fixtures.dart';

void main() {
  late FakeProductRepository products;
  late FakeSaleRepository sales;
  late UndoSaleUseCase undoSale;

  final oldest = aBatch(id: 1, buyPrice: 10000, quantity: 9);
  final newest = aBatch(
    id: 2,
    buyPrice: 11000,
    quantity: 5,
    inputDate: DateTime(2026, 8, 6),
  );

  Sale saleOf({int? batchId, int quantity = 3}) => Sale(
    id: 7,
    productId: 1,
    batchId: batchId,
    productName: 'Coca-Cola 330ml',
    buyPrice: 10000,
    sellPrice: 15000,
    quantity: quantity,
    soldAt: DateTime(2026, 8, 7, 12),
  );

  setUp(() {
    products = FakeProductRepository(
      product: aProduct(),
      batches: [oldest, newest],
    );
    sales = FakeSaleRepository();
    undoSale = UndoSaleUseCase(products, sales);
  });

  test('returns the units to the batch they came from', () async {
    await undoSale(saleOf(batchId: newest.id));

    final restored = products.batches.firstWhere((b) => b.id == newest.id);
    expect(restored.quantity, 8, reason: '5 + 3');
    expect(
      products.batches.firstWhere((b) => b.id == oldest.id).quantity,
      9,
      reason: 'the other batch is untouched',
    );
    expect(sales.deletedIds, [7]);
  });

  test('a sale from before batches existed goes to the oldest', () async {
    await undoSale(saleOf());

    expect(
      products.batches.firstWhere((b) => b.id == oldest.id).quantity,
      12,
      reason: 'the batch that would have sold first',
    );
    expect(sales.deletedIds, [7]);
  });

  test('refuses when the product has been deleted since the sale', () async {
    products.exists = false;

    await expectLater(
      undoSale(saleOf(batchId: newest.id)),
      throwsA(isA<ProductNotFoundFailure>()),
    );

    expect(
      sales.deletedIds,
      isEmpty,
      reason: 'the row must survive so the history is not silently thinned',
    );
  });

  test('rolls the stock back when the sale row cannot be deleted', () async {
    sales.failOnDelete = true;

    await expectLater(
      undoSale(saleOf(batchId: newest.id)),
      throwsA(isA<DatabaseFailure>()),
    );

    expect(
      products.batches.firstWhere((b) => b.id == newest.id).quantity,
      5,
      reason: 'a failed undo must not leave the units credited twice',
    );
  });
}
