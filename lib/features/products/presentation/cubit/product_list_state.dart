import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/app_failure.dart';
import '../../../sales/domain/entities/sale.dart';
import '../../domain/entities/inventory_summary.dart';
import '../../domain/entities/stocked_product.dart';

part 'product_list_state.freezed.dart';

/// Loading state of the product list.
enum ProductListStatus {
  /// The first batch of stock has not arrived yet.
  loading,

  /// Stock is available and up to date.
  ready,

  /// The inventory could not be read at all.
  failure,
}

/// State rendered by the home screen.
///
/// [stock] always holds the *complete* inventory; the search query is applied
/// by [visibleStock] and never touches [summary], so the dashboard keeps
/// describing everything while the user filters the list.
///
/// [lastSale], [lastDeleted] and [actionFailure] are one-shot notifications:
/// the page shows them and then calls
/// `ProductListCubit.consumeNotifications` to clear them, which stops the same
/// snack bar from reappearing on the next rebuild.
@freezed
abstract class ProductListState with _$ProductListState {
  const ProductListState._();

  /// Creates the home screen state.
  const factory ProductListState({
    /// Whether the inventory is still loading, ready, or failed to load.
    @Default(ProductListStatus.loading) ProductListStatus status,

    /// The complete inventory, most recently changed first.
    @Default(<StockedProduct>[]) List<StockedProduct> stock,

    /// The current search text.
    @Default('') String query,

    /// Set when [query] was produced by a scan rather than typed.
    ///
    /// Drives the "Add this product" action on the no-matches state: offering
    /// to create a product is only sensible for a real scanned barcode, never
    /// for arbitrary typed text.
    String? scannedBarcode,

    /// Dashboard figures for the complete inventory.
    @Default(InventorySummary.empty) InventorySummary summary,

    /// Set when the inventory could not be read; the list is replaced by an
    /// error view.
    AppFailure? failure,

    /// Set when an action (sell, delete) failed; shown once, then cleared.
    AppFailure? actionFailure,

    /// Set right after a successful sale; shown once, then cleared.
    Sale? lastSale,

    /// Set right after a successful deletion; shown once, then cleared.
    StockedProduct? lastDeleted,

    /// Set right after a sale was undone; shown once, then cleared.
    Sale? lastUndoneSale,
  }) = _ProductListState;

  /// Whether a search filter is currently applied.
  bool get isSearching => query.trim().isNotEmpty;

  /// The products matching the current search query, in list order.
  List<StockedProduct> get visibleStock {
    if (!isSearching) return stock;
    return stock.where((item) => item.matches(query)).toList(growable: false);
  }

  /// Whether the inventory itself is empty, regardless of the search query.
  bool get hasNoProducts => stock.isEmpty;

  /// Whether a search is active but matched nothing.
  bool get hasNoMatches => isSearching && visibleStock.isEmpty;

  /// Whether the no-matches state should offer to create the scanned product.
  bool get canAddScannedProduct => hasNoMatches && scannedBarcode != null;

  /// Whether any one-shot notification is waiting to be shown.
  bool get hasNotification =>
      actionFailure != null ||
      lastSale != null ||
      lastDeleted != null ||
      lastUndoneSale != null;
}
