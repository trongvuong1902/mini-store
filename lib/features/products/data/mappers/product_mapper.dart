import '../../domain/entities/batch.dart';
import '../../domain/entities/product.dart';
import '../models/batch_entity.dart';
import '../models/product_entity.dart';

/// Converts an ObjectBox [ProductEntity] into the immutable domain [Product].
extension ProductEntityMapper on ProductEntity {
  /// Returns the domain representation of this persistence model.
  ///
  /// The pre-split `buyPrice`, `quantity` and `inputDate` columns are ignored:
  /// they belong to [Batch] now and are read only by the schema migration.
  Product toDomain() => Product(
    id: id,
    barcode: barcode,
    name: name,
    imageFileName: imageFileName,
    sellPrice: sellPrice,
    markupPercent: markupPercent,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

/// Converts the immutable domain [Product] into an ObjectBox [ProductEntity].
extension ProductMapper on Product {
  /// Returns the persistence representation of this domain model.
  ///
  /// An [id] of `0` tells ObjectBox to insert; any other value updates in
  /// place.
  ProductEntity toEntity() => ProductEntity(
    id: id,
    barcode: barcode,
    name: name,
    imageFileName: imageFileName,
    sellPrice: sellPrice,
    markupPercent: markupPercent,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

/// Converts an ObjectBox [BatchEntity] into the immutable domain [Batch].
extension BatchEntityMapper on BatchEntity {
  /// Returns the domain representation of this persistence model.
  Batch toDomain() => Batch(
    id: id,
    productId: productId,
    buyPrice: buyPrice,
    quantity: quantity,
    inputDate: inputDate,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

/// Converts the immutable domain [Batch] into an ObjectBox [BatchEntity].
extension BatchMapper on Batch {
  /// Returns the persistence representation of this domain model.
  BatchEntity toEntity() => BatchEntity(
    id: id,
    productId: productId,
    buyPrice: buyPrice,
    quantity: quantity,
    inputDate: inputDate,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

/// Converts a list of persistence models into domain models.
extension ProductEntityListMapper on List<ProductEntity> {
  /// Returns the domain representation of every element, order preserved.
  List<Product> toDomainList() =>
      map((entity) => entity.toDomain()).toList(growable: false);
}

/// Converts a list of persistence models into domain models.
extension BatchEntityListMapper on List<BatchEntity> {
  /// Returns the domain representation of every element, order preserved.
  List<Batch> toDomainList() =>
      map((entity) => entity.toDomain()).toList(growable: false);
}
