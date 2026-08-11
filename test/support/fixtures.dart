import 'package:owner_storage/features/products/domain/entities/batch.dart';
import 'package:owner_storage/features/products/domain/entities/product.dart';
import 'package:owner_storage/features/products/domain/entities/stocked_product.dart';

/// A product fixture with sensible defaults, overridable per test.
Product aProduct({
  int id = 1,
  String barcode = '8934673001234',
  String name = 'Coca-Cola 330ml',
  String? imageFileName,
  double? sellPrice = 15000,
  double? markupPercent,
  DateTime? createdAt,
  DateTime? updatedAt,
}) => Product(
  id: id,
  barcode: barcode,
  name: name,
  imageFileName: imageFileName,
  sellPrice: sellPrice,
  markupPercent: markupPercent,
  createdAt: createdAt ?? DateTime(2026),
  updatedAt: updatedAt ?? DateTime(2026),
);

/// A batch fixture with sensible defaults, overridable per test.
Batch aBatch({
  int id = 1,
  int productId = 1,
  double buyPrice = 10000,
  int quantity = 12,
  DateTime? inputDate,
  DateTime? updatedAt,
}) {
  final stockedAt = inputDate ?? DateTime(2026, 8, 1);
  return Batch(
    id: id,
    productId: productId,
    buyPrice: buyPrice,
    quantity: quantity,
    inputDate: stockedAt,
    createdAt: stockedAt,
    updatedAt: updatedAt ?? stockedAt,
  );
}

/// A stocked product: one product with its batches, oldest input date first.
StockedProduct aStockedProduct({Product? product, List<Batch>? batches}) {
  final item = product ?? aProduct();
  final lots = batches ?? [aBatch(productId: item.id)];
  return StockedProduct(
    product: item,
    batches: [...lots]..sort((a, b) => a.inputDate.compareTo(b.inputDate)),
  );
}
