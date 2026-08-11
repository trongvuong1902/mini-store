import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/app_failure.dart';
import '../../../sales/domain/entities/sale.dart';
import '../../domain/entities/stocked_product.dart';

part 'product_detail_state.freezed.dart';

/// Loading state of the product detail screen.
enum ProductDetailStatus {
  /// The product has not been read yet.
  loading,

  /// The product and its batches are available.
  ready,

  /// The product no longer exists — deleted from another screen, most likely.
  notFound,

  /// The product could not be read at all.
  failure,
}

/// State rendered by the product detail screen.
///
/// [lastSale] and [actionFailure] are one-shot notifications: the page shows
/// them and then calls `ProductDetailCubit.consumeNotifications`, which stops
/// the same snack bar reappearing on the next rebuild.
@freezed
abstract class ProductDetailState with _$ProductDetailState {
  const ProductDetailState._();

  /// Creates the detail screen state.
  const factory ProductDetailState({
    /// Whether the product is loading, ready, gone, or failed to load.
    @Default(ProductDetailStatus.loading) ProductDetailStatus status,

    /// The product with every batch of it, oldest input date first.
    StockedProduct? item,

    /// Set when the product could not be read; the body is replaced by an
    /// error view.
    AppFailure? failure,

    /// Set when an action (save, delete, sell) failed; shown once.
    AppFailure? actionFailure,

    /// Set right after a successful sale; shown once, then cleared.
    Sale? lastSale,
  }) = _ProductDetailState;

  /// Whether any one-shot notification is waiting to be shown.
  bool get hasNotification => actionFailure != null || lastSale != null;

  /// Whether the product can be sold from at all.
  bool get canSell =>
      (item?.nextToSell) != null && !(item?.isOutOfStock ?? true);
}
