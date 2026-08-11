import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../products/domain/entities/batch.dart';
import '../../../products/domain/entities/product.dart';

part 'sale.freezed.dart';
part 'sale.g.dart';

/// A single recorded sale of one or more units of a product.
///
/// Sales intentionally store a *copy* of the product's name, barcode, photo and
/// prices rather than a live reference. History must stay readable — and its
/// profit figures must stay historically accurate — after the product is
/// repriced, renamed or deleted.
@freezed
abstract class Sale with _$Sale {
  const Sale._();

  /// Creates a sale record.
  const factory Sale({
    /// ObjectBox identifier; `0` means "not persisted yet".
    @Default(0) int id,

    /// Identifier of the product that was sold at the time of the sale.
    ///
    /// May point at a product that no longer exists.
    required int productId,

    /// Batch the units were drawn from, so undoing returns them there.
    ///
    /// Null for sales recorded before batches existed.
    int? batchId,

    /// Product name captured at the time of the sale.
    required String productName,

    /// Product barcode captured at the time of the sale.
    @Default('') String barcode,

    /// Product photo file name captured at the time of the sale.
    String? imageFileName,

    /// Unit buy price at the time of the sale, used to compute [profit].
    required double buyPrice,

    /// Unit sell price at the time of the sale.
    required double sellPrice,

    /// Number of units sold in this transaction.
    required int quantity,

    /// Moment the sale happened.
    required DateTime soldAt,
  }) = _Sale;

  /// Creates a sale from its JSON representation.
  factory Sale.fromJson(Map<String, dynamic> json) => _$SaleFromJson(json);

  /// Creates an unsaved sale that snapshots [product] and [batch] as they are
  /// at this moment.
  ///
  /// The identity and asking price come from the product; the cost comes from
  /// the batch the units are drawn from, which is what makes the recorded
  /// profit true for *this* sale rather than an average.
  ///
  /// [soldAt] is injected rather than read from the clock inside this factory
  /// so callers stay deterministic and testable.
  ///
  /// [sellPrice] is the price actually charged per unit. It is required rather
  /// than defaulted from the product because `Product.sellPrice` is nullable
  /// while a sale's is not: a sale always happened at *some* price, and
  /// [total] and [profit] depend on it. Resolving it is the caller's job, which
  /// forces every path to decide what an unpriced product means — see
  /// `SellProductUseCase`. Pass a value below cost to record a discount or a
  /// giveaway; the product is never repriced by this, so the override lives and
  /// dies with this one sale.
  factory Sale.fromStock({
    required Product product,
    required Batch batch,
    required DateTime soldAt,
    required double sellPrice,
    int quantity = 1,
  }) {
    return Sale(
      productId: product.id,
      batchId: batch.id,
      productName: product.name,
      barcode: product.barcode,
      imageFileName: product.imageFileName,
      buyPrice: batch.buyPrice,
      sellPrice: sellPrice,
      quantity: quantity,
      soldAt: soldAt,
    );
  }

  /// Total amount charged for this sale.
  double get total => sellPrice * quantity;

  /// Total margin earned on this sale.
  double get profit => (sellPrice - buyPrice) * quantity;
}
