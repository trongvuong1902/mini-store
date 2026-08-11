import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/app_failure.dart';
import '../../../../core/services/image_storage_service.dart';
import '../../../sales/domain/entities/sale.dart';
import '../../../sales/domain/usecases/sell_product.dart';
import '../../../sales/domain/usecases/undo_sale.dart';
import '../../domain/entities/batch.dart';
import '../../domain/entities/inventory_summary.dart';
import '../../domain/entities/stocked_product.dart';
import '../../domain/repositories/product_repository.dart';
import 'product_list_state.dart';

/// Drives the home screen: inventory list, search, dashboard, sell and delete.
///
/// The cubit subscribes to [ProductRepository.watchStock] once and lets
/// ObjectBox push updates, so writes made anywhere in the application — adding
/// a product, editing a batch, selling — are reflected here without an explicit
/// refresh.
class ProductListCubit extends Cubit<ProductListState> {
  /// Creates the cubit and immediately starts observing the inventory.
  ProductListCubit(
    this._productRepository,
    this._sellProduct,
    this._undoSale,
    this._imageStorage,
  ) : super(const ProductListState()) {
    _observeStock();
  }

  final ProductRepository _productRepository;
  final SellProductUseCase _sellProduct;
  final UndoSaleUseCase _undoSale;
  final ImageStorageService _imageStorage;

  StreamSubscription<List<StockedProduct>>? _subscription;

  /// Updates the search query; filtering happens in
  /// `ProductListState.visibleStock`.
  ///
  /// Typing clears [ProductListState.scannedBarcode]: once the user edits the
  /// text, the query is no longer a scanned code and offering to create a
  /// product from it would be wrong.
  void search(String query) {
    if (query == state.query) return;
    emit(state.copyWith(query: query, scannedBarcode: null));
  }

  /// Applies a scanned [barcode] as the search filter.
  ///
  /// Used when a scan finds nothing to open: the query narrows the list and
  /// offers to create the product.
  void searchByBarcode(String barcode) {
    final normalized = barcode.trim();
    emit(
      state.copyWith(
        query: normalized,
        scannedBarcode: normalized.isEmpty ? null : normalized,
      ),
    );
  }

  /// Clears the search query.
  void clearSearch() => search('');

  /// Looks up the product carrying [barcode], or `null` when it is unknown.
  ///
  /// The scan button uses this to decide between opening a product and offering
  /// to create one.
  Future<StockedProduct?> findByBarcode(String barcode) async {
    try {
      return await _productRepository.findByBarcode(barcode);
    } on Exception catch (error) {
      if (isClosed) return null;
      emit(state.copyWith(actionFailure: AppFailure.from(error)));
      return null;
    }
  }

  /// Sells [quantity] units of [item] out of [batch] at [unitPrice].
  ///
  /// Omit [unitPrice] to charge the product's list price; pass one to record a
  /// discount or a giveaway for this sale alone.
  Future<void> sell(
    StockedProduct item,
    Batch batch, {
    int quantity = kDefaultSellQuantity,
    double? unitPrice,
  }) async {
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

  /// Reverses [sale], returning its units to the batch they came from.
  ///
  /// Invoked from the undo action on the snack bar shown right after a sale.
  /// That snack bar is owned by the app-level `ScaffoldMessenger`, so it can
  /// outlive the screen that raised it — hence the [isClosed] guards around
  /// every emit that follows an await.
  Future<void> undoSale(Sale sale) async {
    try {
      await _undoSale(sale);
      if (isClosed) return;
      emit(state.copyWith(lastUndoneSale: sale, actionFailure: null));
    } on Exception catch (error) {
      if (isClosed) return;
      emit(state.copyWith(actionFailure: AppFailure.from(error)));
    }
  }

  /// Deletes [item] together with every batch of it and its stored photo.
  ///
  /// The sale history is left untouched: past sales are historical facts and
  /// keep their own copy of the product details.
  Future<void> deleteProduct(StockedProduct item) async {
    try {
      await _productRepository.deleteProduct(item.product.id);
      await _imageStorage.delete(item.imageFileName);
      if (isClosed) return;
      emit(state.copyWith(lastDeleted: item, actionFailure: null));
    } on Exception catch (error) {
      if (isClosed) return;
      emit(state.copyWith(actionFailure: AppFailure.from(error)));
    }
  }

  /// Clears the one-shot notifications after the page has shown them.
  void consumeNotifications() {
    if (!state.hasNotification) return;
    emit(
      state.copyWith(
        actionFailure: null,
        lastSale: null,
        lastDeleted: null,
        lastUndoneSale: null,
      ),
    );
  }

  /// Re-subscribes to the inventory after a load failure.
  Future<void> retry() async {
    await _subscription?.cancel();
    _subscription = null;
    emit(state.copyWith(status: ProductListStatus.loading, failure: null));
    _observeStock();
  }

  void _observeStock() {
    _subscription = _productRepository.watchStock().listen(
      (stock) {
        emit(
          state.copyWith(
            status: ProductListStatus.ready,
            stock: stock,
            summary: InventorySummary.fromStock(stock),
            failure: null,
          ),
        );
      },
      onError: (Object error) {
        emit(
          state.copyWith(
            status: ProductListStatus.failure,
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
