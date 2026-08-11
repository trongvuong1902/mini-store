import 'package:flutter_test/flutter_test.dart';
import 'package:owner_storage/core/error/app_failure.dart';
import 'package:owner_storage/features/products/presentation/cubit/product_detail_cubit.dart';
import 'package:owner_storage/features/products/presentation/cubit/product_detail_state.dart';
import 'package:owner_storage/features/sales/domain/usecases/sell_product.dart';

import '../../support/fake_repositories.dart';
import '../../support/fixtures.dart';

void main() {
  late FakeProductRepository products;
  late FakeSaleRepository sales;
  late ProductDetailCubit cubit;

  final older = aBatch(id: 1, buyPrice: 10000, quantity: 12);
  final newer = aBatch(
    id: 2,
    buyPrice: 11000,
    quantity: 8,
    inputDate: DateTime(2026, 8, 6),
  );

  ProductDetailCubit build() {
    sales = FakeSaleRepository();
    return ProductDetailCubit(
      products,
      SellProductUseCase(products, sales, now: () => DateTime(2026, 8, 7)),
      1,
    );
  }

  setUp(() {
    products = FakeProductRepository(
      product: aProduct(sellPrice: 15000),
      batches: [older, newer],
    );
    cubit = build();
  });

  tearDown(() async => cubit.close());

  test('loads the product with its batches oldest first', () async {
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state.status, ProductDetailStatus.ready);
    expect(cubit.state.item?.batches.map((b) => b.id), [1, 2]);
    expect(cubit.state.item?.totalQuantity, 20);
  });

  test('reports a product that is not there', () async {
    products.exists = false;
    cubit = build();
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state.status, ProductDetailStatus.notFound);
    expect(cubit.state.item, isNull);
  });

  test('average cost is the weighted mean of what is left', () async {
    await Future<void>.delayed(Duration.zero);

    // 12 @ 10.000 + 8 @ 11.000 = 208.000 over 20 units.
    expect(cubit.state.item?.averageBuyPrice, 10400);
  });

  test('editing a batch quantity moves the average', () async {
    await Future<void>.delayed(Duration.zero);

    await cubit.saveBatch(older.copyWith(quantity: 4));

    final saved = products.batches.firstWhere((b) => b.id == older.id);
    expect(saved.quantity, 4);

    // (4×10.000 + 8×11.000) / 12 = 10.666…
    final item = aStockedProduct(batches: products.batches);
    expect(item.averageBuyPrice, closeTo(10666.67, 0.01));
  });

  test('adding a batch stores it against this product', () async {
    await Future<void>.delayed(Duration.zero);

    await cubit.saveBatch(
      aBatch(id: 0, productId: 0, buyPrice: 9000, quantity: 5),
    );

    expect(products.savedBatches.single.productId, 1);
    expect(products.savedBatches.single.buyPrice, 9000);
  });

  test('deleting a batch removes it', () async {
    await Future<void>.delayed(Duration.zero);

    await cubit.deleteBatch(newer);

    expect(products.deletedBatchIds, [newer.id]);
    expect(cubit.state.actionFailure, isNull);
  });

  test('the last batch cannot be deleted', () async {
    products = FakeProductRepository(product: aProduct(), batches: [older]);
    cubit = build();
    await Future<void>.delayed(Duration.zero);

    await cubit.deleteBatch(older);

    expect(
      cubit.state.actionFailure,
      isA<LastBatchFailure>(),
      reason: 'a product with no batches has no stock and no cost',
    );
    expect(products.deletedBatchIds, isEmpty);
  });

  test('selling draws from the chosen batch and records it', () async {
    await Future<void>.delayed(Duration.zero);

    await cubit.sell(newer, quantity: 3);

    expect(sales.recorded.single.batchId, newer.id);
    expect(sales.recorded.single.buyPrice, 11000);
    expect(products.batches.firstWhere((b) => b.id == newer.id).quantity, 5);
  });

  test('selling more than a batch holds is refused', () async {
    await Future<void>.delayed(Duration.zero);

    await cubit.sell(newer, quantity: 99);

    expect(cubit.state.actionFailure, isA<OutOfStockFailure>());
    expect(sales.recorded, isEmpty);
  });
}
