import 'package:objectbox/objectbox.dart';

/// ObjectBox persistence model for a recorded sale.
///
/// The product details are denormalised on purpose — there is no `ToOne`
/// relation to `ProductEntity`. A sale is a historical fact: it must survive
/// the product being renamed, repriced or deleted, and its profit must keep
/// reflecting the prices that applied at the time of the sale.
@Entity()
class SaleEntity {
  /// Creates a persistence model.
  SaleEntity({
    this.id = 0,
    required this.productId,
    required this.batchId,
    required this.productName,
    required this.barcode,
    required this.imageFileName,
    required this.buyPrice,
    required this.sellPrice,
    required this.quantity,
    required this.soldAt,
  });

  /// ObjectBox identifier, assigned on first write. `0` means "new".
  @Id()
  int id;

  /// Identifier the sold product had at the time of the sale.
  @Index()
  int productId;

  /// Batch the units were drawn from, so undoing puts them back where they
  /// came from.
  ///
  /// Null for sales recorded before batches existed; those undo into the
  /// product's oldest batch, which is the best answer still available.
  @Index()
  int? batchId;

  /// Product name captured at the time of the sale.
  String productName;

  /// Product barcode captured at the time of the sale.
  String barcode;

  /// Product photo file name captured at the time of the sale.
  String? imageFileName;

  /// Unit buy price at the time of the sale.
  double buyPrice;

  /// Unit sell price at the time of the sale.
  double sellPrice;

  /// Number of units sold in this transaction.
  int quantity;

  /// Moment the sale happened, persisted as a millisecond epoch and indexed so
  /// the history can be sorted newest-first efficiently.
  @Property(type: PropertyType.date)
  @Index()
  DateTime soldAt;
}
