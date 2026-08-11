import 'package:flutter_test/flutter_test.dart';
import 'package:owner_storage/core/services/image_picker_service.dart';
import 'package:owner_storage/features/products/presentation/cubit/product_form_cubit.dart';
import 'package:owner_storage/features/products/presentation/cubit/product_form_state.dart';

import '../../support/fake_repositories.dart';
import '../../support/fixtures.dart';
import '../../support/test_dependencies.dart';

void main() {
  const barcode = '8934673001234';
  final now = DateTime(2026, 8, 7, 9);

  late FakeProductRepository products;
  late ProductFormCubit cubit;

  final stocked = aProduct(
    imageFileName: 'cola.jpg',
    sellPrice: 16500,
    markupPercent: 50,
  );
  final lastBought = aBatch(
    buyPrice: 11000,
    quantity: 8,
    inputDate: DateTime(2026, 8, 1),
  );

  setUp(() {
    registerTestDependencies();
    products = FakeProductRepository(product: stocked, batches: [lastBought]);
    cubit = ProductFormCubit(
      products,
      ImagePickerService(),
      testImageStorage(),
      now: () => now,
    );
  });

  tearDown(() async {
    await cubit.close();
    await resetTestDependencies();
  });

  test('a blank create starts today with nothing carried over', () async {
    await cubit.load();

    expect(cubit.state.status, ProductFormStatus.ready);
    expect(cubit.state.inputDate, now);
    expect(cubit.state.existingBatches, isEmpty);
    expect(cubit.state.imageFileName, isNull);
    expect(cubit.state.product, isNull);
  });

  test(
    'scanning a stocked barcode carries the photo and the batches',
    () async {
      await cubit.load(initialBarcode: barcode);

      expect(cubit.state.status, ProductFormStatus.ready);
      expect(cubit.state.barcode, barcode);
      expect(cubit.state.imageFileName, 'cola.jpg');
      expect(cubit.state.existingBatches, [lastBought]);
      expect(cubit.state.hasExistingBatches, isTrue);
      expect(
        cubit.state.recommendedFrom?.buyPrice,
        11000,
        reason: 'the last buy price is what the form recommends',
      );
      expect(
        cubit.state.product,
        isNull,
        reason: 'this creates a new batch rather than editing the product',
      );
      expect(cubit.state.inputDate, now);
    },
  );

  test('an unknown barcode leaves the form blank', () async {
    await cubit.load(initialBarcode: '000');

    expect(cubit.state.barcode, '000');
    expect(cubit.state.existingBatches, isEmpty);
    expect(cubit.state.imageFileName, isNull);
  });

  test('editing loads the product without its batches', () async {
    await cubit.load(productId: 1);

    expect(cubit.state.product, stocked);
    expect(
      cubit.state.existingBatches,
      isEmpty,
      reason: 'batches are edited on the detail screen, not here',
    );
  });

  test('the input date can be changed', () async {
    await cubit.load();
    cubit.setInputDate(DateTime(2026, 7, 15));

    expect(cubit.state.inputDate, DateTime(2026, 7, 15));
  });

  test('creating writes an unpriced product and its first batch', () async {
    // A barcode nothing is stocked under, so this is a genuine creation.
    await cubit.load(initialBarcode: '000');
    cubit.setInputDate(DateTime(2026, 8, 6));

    await cubit.submit(
      name: 'Pepsi 330ml',
      buyPrice: '11000',
      quantity: '8',
    );

    final product = products.savedProducts.single;
    expect(product.name, 'Pepsi 330ml');
    expect(
      product.sellPrice,
      isNull,
      reason: 'what to charge is decided later, on the detail screen',
    );
    expect(product.isPriced, isFalse);
    expect(product.markupPercent, isNull);

    final batch = products.savedBatches.single;
    expect(batch.buyPrice, 11000);
    expect(batch.quantity, 8);
    expect(batch.inputDate, DateTime(2026, 8, 6));
    expect(batch.id, 0, reason: 'stock always arrives as a new batch');
  });

  test('editing writes the product alone, leaving batches untouched', () async {
    await cubit.load(productId: 1);

    await cubit.submit(name: 'Coca-Cola 350ml', buyPrice: '', quantity: '');

    expect(products.savedProducts.single.name, 'Coca-Cola 350ml');
    expect(
      products.savedProducts.single.sellPrice,
      16500,
      reason: 'editing identity must not wipe a price already set',
    );
    expect(
      products.savedBatches,
      isEmpty,
      reason: 'the stock fields are not even shown when editing',
    );
  });

  group('restocking a barcode that is already stocked', () {
    setUp(() => cubit.load(initialBarcode: barcode));

    test('adds a batch to the existing product', () async {
      cubit.setInputDate(DateTime(2026, 8, 11));

      await cubit.submit(name: '', buyPrice: '12000', quantity: '6');

      final batch = products.savedBatches.single;
      expect(batch.productId, stocked.id, reason: 'onto the product that owns');
      expect(batch.buyPrice, 12000);
      expect(batch.quantity, 6);
      expect(batch.inputDate, DateTime(2026, 8, 11));
      expect(batch.id, 0, reason: 'a new batch, never an update of the last');
    });

    test('writes no product at all', () async {
      await cubit.submit(name: '', buyPrice: '12000', quantity: '6');

      // Saving one would hand saveProduct a barcode it already owns, which is
      // exactly the DuplicateBarcodeFailure that made restocking impossible.
      expect(products.savedProducts, isEmpty);
      expect(products.product.name, 'Coca-Cola 330ml');
      expect(products.product.imageFileName, 'cola.jpg');
    });

    test('leaves the existing stock in place', () async {
      await cubit.submit(name: '', buyPrice: '12000', quantity: '6');

      expect(
        products.batches.length,
        2,
        reason: 'the batch bought before is still there',
      );
      expect(products.stock, 14, reason: '8 already held plus 6 added');
    });

    test('an empty name is not a validation failure', () async {
      await cubit.submit(name: '', buyPrice: '12000', quantity: '6');

      expect(
        cubit.state.savedProduct,
        isNotNull,
        reason: 'the name is shown read-only, so there is none to type',
      );
    });

    test('still refuses a missing quantity', () async {
      await cubit.submit(name: '', buyPrice: '12000', quantity: '');

      expect(products.savedBatches, isEmpty);
      expect(cubit.state.savedProduct, isNull);
    });
  });
}
