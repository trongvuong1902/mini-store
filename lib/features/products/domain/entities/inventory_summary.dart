import 'package:freezed_annotation/freezed_annotation.dart';

import 'stocked_product.dart';

part 'inventory_summary.freezed.dart';

/// Aggregated figures describing the whole inventory.
///
/// Rendered by the dashboard at the top of the home screen. Computing these
/// numbers here — rather than inside a widget — keeps the arithmetic testable
/// and out of the presentation layer.
@freezed
abstract class InventorySummary with _$InventorySummary {
  const InventorySummary._();

  /// Creates an inventory summary from already aggregated values.
  const factory InventorySummary({
    /// Number of distinct products in the inventory.
    required int totalProducts,

    /// Number of units across every batch of every product.
    required int totalUnits,

    /// Sum of `buyPrice × quantity` over every batch.
    required double inventoryValue,

    /// Sum of `sellPrice × quantity` over every **priced** product.
    required double potentialRevenue,

    /// Profit the priced stock would return, ignoring the unpriced entirely.
    ///
    /// Deliberately *not* [potentialRevenue] minus [inventoryValue]: unpriced
    /// stock contributes cost to that total but can contribute no revenue, so
    /// the subtraction would report a loss for stock nobody has priced yet.
    required double potentialProfit,

    /// How many products are still waiting for a price.
    ///
    /// [potentialRevenue] and [potentialProfit] describe only the priced
    /// subset. A figure computed over a subset without saying so is a figure
    /// that misleads, so the dashboard says so.
    required int unpricedCount,
  }) = _InventorySummary;

  /// A summary describing an empty inventory.
  static const InventorySummary empty = InventorySummary(
    totalProducts: 0,
    totalUnits: 0,
    inventoryValue: 0,
    potentialRevenue: 0,
    potentialProfit: 0,
    unpricedCount: 0,
  );

  /// Whether any product is still waiting for a price.
  bool get hasUnpriced => unpricedCount > 0;

  /// Aggregates [stock] into a single summary.
  ///
  /// This must always be computed from the *complete* inventory, never from a
  /// search-filtered subset, so the dashboard keeps describing everything while
  /// the user is typing in the search field.
  static InventorySummary fromStock(List<StockedProduct> stock) {
    var totalUnits = 0;
    var inventoryValue = 0.0;
    var potentialRevenue = 0.0;
    var pricedInventoryValue = 0.0;
    var unpricedCount = 0;

    for (final item in stock) {
      totalUnits += item.totalQuantity;
      // Unpriced stock is still capital sitting in the cupboard, so it counts
      // here — it just cannot answer for any revenue.
      inventoryValue += item.inventoryValue;

      if (item.isPriced) {
        potentialRevenue += item.potentialRevenue;
        pricedInventoryValue += item.inventoryValue;
      } else {
        unpricedCount++;
      }
    }

    return InventorySummary(
      totalProducts: stock.length,
      totalUnits: totalUnits,
      inventoryValue: inventoryValue,
      potentialRevenue: potentialRevenue,
      // Against the cost of the priced subset only. Using inventoryValue here
      // would subtract the cost of unpriced stock from revenue it was never
      // counted in, showing a loss the moment anything is scanned in.
      potentialProfit: potentialRevenue - pricedInventoryValue,
      unpricedCount: unpricedCount,
    );
  }
}
