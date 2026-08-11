import 'package:objectbox/objectbox.dart';

/// ObjectBox persistence model for a product's identity and pricing.
///
/// A product is *what* is sold — barcode, name, photo, and the price it sells
/// at. *How much* is in stock lives in `BatchEntity`, one row per purchase.
/// Keeping the sell price here means a product cannot hold two of them.
///
/// ObjectBox requires a mutable class with a settable `int` identifier, which
/// is incompatible with the immutable freezed domain model; this class mirrors
/// `Product` and is converted through `ProductEntityMapper`.
@Entity()
class ProductEntity {
  /// Creates a persistence model.
  ProductEntity({
    this.id = 0,
    required this.barcode,
    required this.name,
    required this.imageFileName,
    required this.markupPercent,
    this.sellPrice,
    required this.createdAt,
    required this.updatedAt,
    this.buyPrice = 0,
    this.quantity = 0,
    this.inputDate,
  });

  /// ObjectBox identifier, assigned on first write. `0` means "new".
  @Id()
  int id;

  /// Scanned barcode, or an empty string when the product has none.
  ///
  /// Unique among non-empty barcodes: one barcode is one product, and
  /// restocking adds a batch rather than a second product.
  @Index()
  String barcode;

  /// Human readable product name.
  String name;

  /// File name of the product photo inside the managed image directory.
  String? imageFileName;

  /// Price charged per unit, shared by every batch of this product.
  ///
  /// `null` until the product has been priced. Nullability is a Dart-side
  /// concern only: ObjectBox matches properties by name and its stored model
  /// has no notion of it, so this property keeps its id and its data.
  double? sellPrice;

  /// Markup the user entered, as a percentage over a batch's buy price.
  ///
  /// Stored rather than derived: rounding the sell price to whole đồng means a
  /// re-derived figure can drift from what was typed.
  double? markupPercent;

  /// Moment the product was first stored.
  @Property(type: PropertyType.date)
  DateTime createdAt;

  /// Moment the product was last modified.
  @Property(type: PropertyType.date)
  DateTime updatedAt;

  // ---------------------------------------------------------------------------
  // Pre-split columns. Read once by `SchemaMigration`, never written again.
  //
  // Before products and batches were separate tables, each row here *was* a
  // batch and carried these three values. They keep their original names and
  // types deliberately: renaming or retyping a property makes ObjectBox drop
  // the column and re-add it, which would destroy the very data the migration
  // exists to read. They can be retired properly once every install has passed
  // schema version 2.
  // ---------------------------------------------------------------------------

  /// Buy price of the batch this row used to represent. Migration only.
  double buyPrice;

  /// Stock of the batch this row used to represent. Migration only.
  int quantity;

  /// Input date of the batch this row used to represent. Migration only.
  @Property(type: PropertyType.date)
  DateTime? inputDate;
}
