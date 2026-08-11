import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/app_failure.dart';
import '../../../sales/domain/usecases/sell_product.dart';
import '../../domain/entities/batch.dart';
import '../../domain/entities/stocked_product.dart';
import '../../domain/repositories/product_repository.dart';
import 'product_detail_state.dart';

/// Drives the product detail screen: the batch list and everything done to it.
///
/// Subscribes to the inventory stream and picks its own product out of it, so
/// a batch saved here — or a sale made anywhere else — refreshes the screen
/// without an explicit reload.
class ProductDetailCubit extends Cubit<ProductDetailState> {
  /// Creates the cubit and starts observing the product identified by
  /// [productId].
  ProductDetailCubit(this._productRepository, this._sellProduct, this.productId)
    : super(const ProductDetailState()) {
    _observe();
  }

  final ProductRepository _productRepository;
  final SellProductUseCase _sellProduct;

  /// The product this screen is showing.
  final int productId;

  StreamSubscription<List<StockedProduct>>? _subscription;

  /// Saves [batch], inserting it when new and updating it otherwise.
  Future<void> saveBatch(Batch batch) async {
    try {
      await _productRepository.saveBatch(batch.copyWith(productId: productId));
      if (isClosed) return;
      emit(state.copyWith(actionFailure: null));
    } on Exception catch (error) {
      if (isClosed) return;
      emit(state.copyWith(actionFailure: AppFailure.from(error)));
    }
  }

  /// Sets what the product sells for.
  ///
  /// [markupPercent] is stored as entered rather than re-derived from
  /// [sellPrice], because rounding the price to whole đồng means a percentage
  /// computed back from it can differ from the one the user typed.
  Future<void> setPrice({
    required double sellPrice,
    double? markupPercent,
  }) async {
    final item = state.item;
    if (item == null) return;

    try {
      await _productRepository.saveProduct(
        item.product.copyWith(
          sellPrice: sellPrice,
          markupPercent: markupPercent,
        ),
      );
      if (isClosed) return;
      emit(state.copyWith(actionFailure: null));
    } on Exception catch (error) {
      if (isClosed) return;
      emit(state.copyWith(actionFailure: AppFailure.from(error)));
    }
  }

  /// Removes [batch].
  ///
  /// The repository refuses to remove a product's only batch — a product with
  /// no batches has no stock and no cost — and that refusal surfaces here as
  /// [LastBatchFailure].
  Future<void> deleteBatch(Batch batch) async {
    try {
      await _productRepository.deleteBatch(batch.id);
      if (isClosed) return;
      emit(state.copyWith(actionFailure: null));
    } on Exception catch (error) {
      if (isClosed) return;
      emit(state.copyWith(actionFailure: AppFailure.from(error)));
    }
  }

  /// Sells [quantity] units out of [batch] at [unitPrice].
  Future<void> sell(
    Batch batch, {
    int quantity = kDefaultSellQuantity,
    double? unitPrice,
  }) async {
    final item = state.item;
    if (item == null) return;

    if (!item.isPriced) {
      emit(state.copyWith(actionFailure: const NotPricedFailure()));
      return;
    }
    if (!batch.canSell(quantity)) {
      emit(state.copyWith(actionFailure: const OutOfStockFailure()));
      return;
    }

    try {
      final sale = await _sellProduct(
        product: item.product,
        batch: batch,
        quantity: quantity,
        unitPrice: unitPrice,
      );
      if (isClosed) return;
      emit(state.copyWith(lastSale: sale, actionFailure: null));
    } on Exception catch (error) {
      if (isClosed) return;
      emit(state.copyWith(actionFailure: AppFailure.from(error)));
    }
  }

  /// Clears the one-shot notifications after the page has shown them.
  void consumeNotifications() {
    if (!state.hasNotification) return;
    emit(state.copyWith(actionFailure: null, lastSale: null));
  }

  void _observe() {
    _subscription = _productRepository.watchStock().listen(
      (stock) {
        StockedProduct? found;
        for (final candidate in stock) {
          if (candidate.product.id == productId) {
            found = candidate;
            break;
          }
        }

        emit(
          state.copyWith(
            status: found == null
                ? ProductDetailStatus.notFound
                : ProductDetailStatus.ready,
            item: found,
            failure: null,
          ),
        );
      },
      onError: (Object error) {
        emit(
          state.copyWith(
            status: ProductDetailStatus.failure,
            failure: AppFailure.from(error),
          ),
        );
      },
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
