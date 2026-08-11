import 'package:objectbox/objectbox.dart';

/// ObjectBox persistence model for one batch of stock.
///
/// A batch is a single purchase: so many units, at a price, on a date. A
/// product is restocked by adding another batch rather than by overwriting the
/// old one, so the cost history survives.
///
/// [productId] is a plain indexed identifier rather than a `ToOne` relation,
/// matching the choice already made for `SaleEntity` — it keeps the mappers
/// free of the store and the reads explicit.
@Entity()
class BatchEntity {
  /// Creates a persistence model.
  BatchEntity({
    this.id = 0,
    required this.productId,
    required this.buyPrice,
    required this.quantity,
    required this.inputDate,
    required this.createdAt,
    required this.updatedAt,
  });

  /// ObjectBox identifier, assigned on first write. `0` means "new".
  @Id()
  int id;

  /// Identifier of the product this batch stocks.
  @Index()
  int productId;

  /// Price paid per unit for this batch.
  double buyPrice;

  /// Units of this batch still in stock.
  int quantity;

  /// When this batch was taken into stock, persisted as a millisecond epoch.
  ///
  /// Batches sell oldest first, so this is also their queue position.
  @Property(type: PropertyType.date)
  DateTime inputDate;

  /// Moment the batch was first stored.
  @Property(type: PropertyType.date)
  DateTime createdAt;

  /// Moment the batch was last modified.
  @Property(type: PropertyType.date)
  DateTime updatedAt;
}
