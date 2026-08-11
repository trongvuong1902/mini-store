import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/constants/app_constants.dart';
import 'batch.dart';
import 'product.dart';

part 'stocked_product.freezed.dart';

/// A product together with every batch of it currently on the books.
///
/// This is what the home list renders and what a sale draws from: one row per
/// product, its stock summed across batches, and the aggregate cost figures
/// that only make sense once the batches are read together.
@freezed
abstract class StockedProduct with _$StockedProduct {
  const StockedProduct._();

  /// Creates a product with its batches.
  const factory StockedProduct({
    /// Identity and pricing.
    required Product product,

    /// The batches, ordered oldest [Batch.inputDate] first — the order they
    /// sell in. May be empty only while a product is being created.
    required List<Batch> batches,
  }) = _StockedProduct;

  /// Identifier of the underlying product, used as the list's widget key.
  int get id => product.id;

  /// Name shown for the row.
  String get name => product.name;

  /// Barcode shared by every batch, or an empty string.
  String get barcode => product.barcode;

  /// Photo shown for the row.
  String? get imageFileName => product.imageFileName;

  /// Price the next sale will charge, or `null` while the product is unpriced.
  double? get sellPrice => product.sellPrice;

  /// Whether a price has been decided, and so whether this can be sold.
  bool get isPriced => product.isPriced;

  /// The batch a sale draws from: the oldest one that still has stock.
  ///
  /// Returns `null` only when the product has no batches at all.
  Batch? get nextToSell {
    for (final batch in batches) {
      if (!batch.isOutOfStock) return batch;
    }
    return batches.isEmpty ? null : batches.first;
  }

  /// Units in stock across every batch.
  int get totalQuantity =>
      batches.fold(0, (sum, batch) => sum + batch.quantity);

  /// Capital tied up in the remaining stock.
  double get inventoryValue =>
      batches.fold(0, (sum, batch) => sum + batch.stockValue);

  /// What the stock on hand cost, per unit.
  ///
  /// Weighted by the units *still left* rather than by everything ever bought,
  /// so it describes what is actually in the cupboard — and so that
  /// `averageBuyPrice × totalQuantity` equals [inventoryValue] exactly, which
  /// is the figure the dashboard already shows.
  ///
  /// Returns `0` when nothing is left, rather than dividing by zero.
  double get averageBuyPrice {
    final quantity = totalQuantity;
    if (quantity <= 0) return 0;
    return inventoryValue / quantity;
  }

  /// Cost basis to mark a price up against.
  ///
  /// Normally the average cost of the stock on hand. That is `0` once
  /// everything has sold, which would leave the pricing dialog with nothing to
  /// compute a percentage against — so an empty product falls back to what the
  /// most recent batch cost. Batches survive at quantity zero, and a product
  /// always keeps at least one, so this is only `0` for a product mid-creation.
  double get pricingBasis {
    final average = averageBuyPrice;
    if (average > 0) return average;
    return batches.isEmpty ? 0 : batches.last.buyPrice;
  }

  /// Revenue the remaining stock would bring in if it all sold.
  ///
  /// `0` while unpriced — there is no revenue to project from a price nobody
  /// has set. Callers aggregating across products must skip those rather than
  /// treat this zero as a real figure; see `InventorySummary.fromStock`.
  double get potentialRevenue => (product.sellPrice ?? 0) * totalQuantity;

  /// Profit the remaining stock would bring in if it all sold.
  ///
  /// `0` rather than a loss while unpriced: stock whose price is still to be
  /// decided is not evidence of losing money.
  double get potentialProfit =>
      isPriced ? potentialRevenue - inventoryValue : 0;

  /// The markup the sell price represents over the average cost.
  double? get markupPercent => product.effectiveMarkupPercent(averageBuyPrice);

  /// Whether the product has run out entirely.
  bool get isOutOfStock => totalQuantity <= 0;

  /// Whether stock is running low, but has not run out.
  bool get isLowStock =>
      totalQuantity > 0 && totalQuantity < kLowStockThreshold;

  /// Whether more than one batch is stocked, which is when the sell dialog
  /// offers a choice.
  bool get hasMultipleBatches => batches.length > 1;

  /// Batches that can still be sold from.
  List<Batch> get sellableBatches =>
      batches.where((batch) => !batch.isOutOfStock).toList(growable: false);

  /// Whether [query] matches the product's name or barcode.
  bool matches(String query) => product.matches(query);
}
