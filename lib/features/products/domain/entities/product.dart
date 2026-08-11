import 'package:freezed_annotation/freezed_annotation.dart';

import '../pricing.dart';

part 'product.freezed.dart';
part 'product.g.dart';

/// An item stocked in the office and sold to coworkers.
///
/// A product is *what* is sold — barcode, name, photo, and the price it sells
/// at. *How much* is on hand lives in [Batch], one row per purchase, so a
/// product holds exactly one sell price no matter how many times it has been
/// restocked.
///
/// This is the immutable domain representation. It is decoupled from the
/// ObjectBox model (`ProductEntity`), which must be mutable with a settable
/// identifier.
@freezed
abstract class Product with _$Product {
  const Product._();

  /// Creates a product.
  ///
  /// [barcode] may be empty for an item entered by hand. [imageFileName] holds
  /// only the *file name* of the photo, never an absolute path — absolute paths
  /// break on iOS because the app container is relocated between installs.
  const factory Product({
    /// ObjectBox identifier; `0` means "not persisted yet".
    @Default(0) int id,

    /// Scanned barcode, or an empty string when the product has none.
    @Default('') String barcode,

    /// Human readable product name. Never empty for a valid product.
    required String name,

    /// File name of the product photo, or `null` when there is no photo.
    String? imageFileName,

    /// Price charged per unit, shared by every batch.
    ///
    /// `null` until the product is priced. Scanning stock in only captures what
    /// is known at the time — photo, name, cost and quantity — so a product
    /// exists before anyone has decided what to charge for it.
    double? sellPrice,

    /// Markup the user entered, as a percentage over a batch's buy price.
    double? markupPercent,

    /// Moment the product was first stored.
    required DateTime createdAt,

    /// Moment the product was last modified.
    required DateTime updatedAt,
  }) = _Product;

  /// Creates a product from its JSON representation.
  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  /// Whether this product has never been persisted.
  bool get isNew => id == 0;

  /// Whether the product has a barcode attached.
  bool get hasBarcode => barcode.trim().isNotEmpty;

  /// Whether a price has been decided, and so whether the product can be sold.
  ///
  /// The single definition of "priced". A stored `0` counts as unpriced too:
  /// giving something away is a decision made per sale, never a list price.
  bool get isPriced => (sellPrice ?? 0) > 0;

  /// The markup as entered, or derived against [buyPrice] when never entered.
  ///
  /// The markup is only meaningful relative to a cost, and cost lives on a
  /// batch — so the caller supplies the one it is asking about, usually the
  /// most recent purchase.
  ///
  /// `null` for an unpriced product. Returning the stored [markupPercent] there
  /// would report a margin over a price that does not exist.
  double? effectiveMarkupPercent(double buyPrice) {
    final price = sellPrice;
    if (price == null) return null;
    return markupPercent ??
        Pricing.markupFrom(buyPrice: buyPrice, sellPrice: price);
  }

  /// Whether [query] matches this product's name or barcode.
  ///
  /// Matching is case-insensitive and substring based, which is what the home
  /// screen's realtime search filter needs.
  bool matches(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return true;
    return name.toLowerCase().contains(normalized) ||
        barcode.toLowerCase().contains(normalized);
  }
}
