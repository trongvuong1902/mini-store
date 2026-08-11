import 'package:flutter_test/flutter_test.dart';
import 'package:owner_storage/core/database/schema_migration.dart';
import 'package:owner_storage/features/products/data/models/product_entity.dart';

void main() {
  /// A row as it looked before products and batches were split: the product
  /// columns and the batch columns on one record.
  ProductEntity legacyRow({
    required int id,
    String barcode = '8934673001234',
    String name = 'Coca-Cola 330ml',
    String? imageFileName,
    double buyPrice = 10000,
    double? sellPrice = 15000,
    int quantity = 12,
    DateTime? inputDate,
    DateTime? createdAt,
  }) => ProductEntity(
    id: id,
    barcode: barcode,
    name: name,
    imageFileName: imageFileName,
    sellPrice: sellPrice,
    markupPercent: null,
    createdAt: createdAt ?? DateTime(2026),
    updatedAt: DateTime(2026),
    buyPrice: buyPrice,
    quantity: quantity,
    inputDate: inputDate,
  );

  test('an empty store needs no plan', () {
    expect(SchemaMigration.planSplit(const []), isEmpty);
  });

  test('one row becomes one product with one batch', () {
    final plan = SchemaMigration.planSplit([
      legacyRow(id: 1, inputDate: DateTime(2026, 8, 1)),
    ]);

    expect(plan, hasLength(1));
    expect(plan.single.survivingProductId, 1);
    expect(plan.single.discardedProductIds, isEmpty);
    expect(plan.single.batches, hasLength(1));
    expect(plan.single.batches.single.buyPrice, 10000);
    expect(plan.single.batches.single.quantity, 12);
    expect(plan.single.batches.single.inputDate, DateTime(2026, 8, 1));
  });

  test('rows sharing a barcode collapse into one product', () {
    final plan = SchemaMigration.planSplit([
      legacyRow(
        id: 1,
        buyPrice: 10000,
        quantity: 12,
        inputDate: DateTime(2026, 8, 1),
      ),
      legacyRow(
        id: 2,
        buyPrice: 11000,
        quantity: 8,
        inputDate: DateTime(2026, 8, 6),
      ),
    ]);

    expect(plan, hasLength(1), reason: 'one barcode is one product');
    expect(
      plan.single.survivingProductId,
      2,
      reason: 'identity comes from the most recently stocked row',
    );
    expect(plan.single.discardedProductIds, [1]);
    expect(plan.single.batches, hasLength(2), reason: 'nothing is lost');
    expect(
      plan.single.batches.every((b) => b.productId == 2),
      isTrue,
      reason: 'both batches hang off the surviving product',
    );
  });

  test('every batch keeps its own cost, quantity and date', () {
    final plan = SchemaMigration.planSplit([
      legacyRow(
        id: 1,
        buyPrice: 10000,
        quantity: 12,
        inputDate: DateTime(2026, 8, 1),
      ),
      legacyRow(
        id: 2,
        buyPrice: 11000,
        quantity: 8,
        inputDate: DateTime(2026, 8, 6),
      ),
    ]);

    final batches = plan.single.batches;
    expect(batches.map((b) => b.buyPrice), [11000, 10000]);
    expect(batches.map((b) => b.quantity), [8, 12]);
    expect(batches.map((b) => b.inputDate), [
      DateTime(2026, 8, 6),
      DateTime(2026, 8, 1),
    ]);
    expect(
      batches.fold<int>(0, (sum, b) => sum + b.quantity),
      20,
      reason: 'the total stock survives the split',
    );
  });

  test('rows without a barcode each stand alone', () {
    final plan = SchemaMigration.planSplit([
      legacyRow(id: 1, barcode: '', name: 'Tea'),
      legacyRow(id: 2, barcode: '', name: 'Tea'),
    ]);

    expect(
      plan,
      hasLength(2),
      reason: 'nothing legitimately groups two unbarcoded rows',
    );
    expect(plan.every((g) => g.discardedProductIds.isEmpty), isTrue);
  });

  test('different barcodes stay apart', () {
    final plan = SchemaMigration.planSplit([
      legacyRow(id: 1, barcode: '111'),
      legacyRow(id: 2, barcode: '222'),
    ]);

    expect(plan, hasLength(2));
  });

  test('a row written before input dates falls back to its creation', () {
    final row = legacyRow(id: 1, createdAt: DateTime(2026, 5, 4));

    expect(SchemaMigration.stockedAt(row), DateTime(2026, 5, 4));
    expect(
      SchemaMigration.planSplit([row]).single.batches.single.inputDate,
      DateTime(2026, 5, 4),
    );
  });

  test('the survivor is chosen by stock date, not by row order', () {
    final plan = SchemaMigration.planSplit([
      legacyRow(id: 9, inputDate: DateTime(2026, 8, 9), name: 'Newest'),
      legacyRow(id: 1, inputDate: DateTime(2026, 8, 1), name: 'Oldest'),
    ]);

    expect(plan.single.survivingProductId, 9);
  });
}
