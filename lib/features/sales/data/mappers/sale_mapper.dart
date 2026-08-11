import '../../domain/entities/sale.dart';
import '../models/sale_entity.dart';

/// Converts an ObjectBox [SaleEntity] into the immutable domain [Sale].
extension SaleEntityMapper on SaleEntity {
  /// Returns the domain representation of this persistence model.
  Sale toDomain() => Sale(
    id: id,
    productId: productId,
    batchId: batchId,
    productName: productName,
    barcode: barcode,
    imageFileName: imageFileName,
    buyPrice: buyPrice,
    sellPrice: sellPrice,
    quantity: quantity,
    soldAt: soldAt,
  );
}

/// Converts the immutable domain [Sale] into an ObjectBox [SaleEntity].
extension SaleMapper on Sale {
  /// Returns the persistence representation of this domain model.
  SaleEntity toEntity() => SaleEntity(
    id: id,
    productId: productId,
    batchId: batchId,
    productName: productName,
    barcode: barcode,
    imageFileName: imageFileName,
    buyPrice: buyPrice,
    sellPrice: sellPrice,
    quantity: quantity,
    soldAt: soldAt,
  );
}

/// Converts a list of persistence models into domain models.
extension SaleEntityListMapper on List<SaleEntity> {
  /// Returns the domain representation of every element, order preserved.
  List<Sale> toDomainList() =>
      map((entity) => entity.toDomain()).toList(growable: false);
}
