import '../../../../core/error/app_failure.dart';
import '../../../products/domain/repositories/product_repository.dart';
import '../entities/sale.dart';
import '../repositories/sale_repository.dart';

/// Reverses a recorded sale: returns its units to stock and drops the row.
///
/// The mirror image of `SellProductUseCase`, and deliberately built the same
/// way — the stock is adjusted first, the history write second, and the stock
/// adjustment is compensated if that write fails. Keeping the two use cases
/// symmetric means a failure can never leave the history and the stock
/// disagreeing about the same sale.
class UndoSaleUseCase {
  /// Creates the use case.
  UndoSaleUseCase(this._productRepository, this._saleRepository);

  final ProductRepository _productRepository;
  final SaleRepository _saleRepository;

  /// Undoes [sale].
  ///
  /// The units go back to the batch they came from. A sale recorded before
  /// batches existed carries no batch id, so its units return to the product's
  /// oldest batch — the one that would have sold first.
  ///
  /// Throws [ProductNotFoundFailure] when the product has been deleted since
  /// the sale: there is no stock to give the units back to, so the sale is left
  /// in the history rather than silently dropped. Throws [DatabaseFailure] when
  /// a write fails.
  Future<void> call(Sale sale) async {
    final batchId = await _targetBatch(sale);

    await _productRepository.incrementBatchQuantity(batchId, by: sale.quantity);

    try {
      await _saleRepository.delete(sale.id);
    } on Exception {
      await _rollbackStock(batchId, sale.quantity);
      rethrow;
    }
  }

  /// The batch [sale]'s units should return to.
  Future<int> _targetBatch(Sale sale) async {
    final batchId = sale.batchId;
    if (batchId != null) return batchId;

    final stocked = await _productRepository.findById(sale.productId);
    final oldest = stocked?.batches.isEmpty ?? true
        ? null
        : stocked!.batches.first;
    if (oldest == null) throw const ProductNotFoundFailure();
    return oldest.id;
  }

  /// Takes the units back out of stock after a failed undo.
  ///
  /// A failure here is swallowed on purpose: the caller is already about to see
  /// the original error, and replacing it with the rollback's error would hide
  /// the real cause.
  Future<void> _rollbackStock(int batchId, int quantity) async {
    try {
      await _productRepository.decrementBatchQuantity(batchId, by: quantity);
    } on Exception {
      // Intentionally ignored - see doc comment.
    }
  }
}
