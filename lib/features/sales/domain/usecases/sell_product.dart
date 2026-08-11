import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/app_failure.dart';
import '../../../products/domain/entities/batch.dart';
import '../../../products/domain/entities/product.dart';
import '../../../products/domain/repositories/product_repository.dart';
import '../entities/sale.dart';
import '../repositories/sale_repository.dart';

/// Sells units from one batch: removes them from that batch and records it.
///
/// This is the one operation that spans both features, which is why it lives in
/// a use case rather than in either repository.
///
/// The two writes cannot share an ObjectBox transaction without leaking the
/// store into the domain layer, so the stock decrement runs first and is
/// compensated if recording the sale fails. That ordering matters: a failure
/// can never leave the history claiming a sale that did not reduce stock, and
/// the inverse — stock reduced without a recorded sale — is undone explicitly
/// below.
class SellProductUseCase {
  /// Creates the use case.
  ///
  /// [now] is injectable so the recorded timestamp can be pinned in tests.
  SellProductUseCase(
    this._productRepository,
    this._saleRepository, {
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final ProductRepository _productRepository;
  final SaleRepository _saleRepository;
  final DateTime Function() _now;

  /// Sells [quantity] units of [product] out of [batch].
  ///
  /// [unitPrice] overrides what is charged per unit; omit it to sell at the
  /// product's list price. A discount applies to this sale only — the product
  /// is never repriced here. Zero is allowed, so a unit can be given away.
  ///
  /// Throws [NotPricedFailure] when the product has no sell price yet,
  /// [OutOfStockFailure] when the batch no longer holds [quantity] units,
  /// [BatchNotFoundFailure] when it has been deleted meanwhile, and
  /// [DatabaseFailure] when a write fails.
  Future<Sale> call({
    required Product product,
    required Batch batch,
    int quantity = kDefaultSellQuantity,
    double? unitPrice,
  }) async {
    if (quantity <= 0) {
      throw const UnknownFailure(debugMessage: 'sell quantity must be > 0');
    }
    if (unitPrice != null && unitPrice < 0) {
      throw const UnknownFailure(debugMessage: 'sell price cannot be negative');
    }
    // Refused even when an explicit unitPrice is given. Selling something
    // nobody has priced is a decision that belongs on the product, not
    // improvised at the till — and pricing it is one tap away on its detail
    // screen. Checked here, before the decrement below, because every guard
    // that runs after it would leave stock reduced for a sale that never
    // happened.
    if (!product.isPriced) throw const NotPricedFailure();

    // The name comes from the product, the cost from the batch being drawn
    // down — which is what the history has to preserve.
    final sale = Sale.fromStock(
      product: product,
      batch: batch,
      soldAt: _now(),
      quantity: quantity,
      sellPrice: unitPrice ?? product.sellPrice!,
    );

    await _productRepository.decrementBatchQuantity(batch.id, by: quantity);

    try {
      return await _saleRepository.record(sale);
    } on Exception {
      await _restoreStock(batch.id, quantity);
      rethrow;
    }
  }

  /// Puts [quantity] units back into the batch after a failed sale.
  ///
  /// A failure here is swallowed on purpose: the caller is already about to see
  /// the original error, and replacing it with the rollback's error would hide
  /// the real cause.
  Future<void> _restoreStock(int batchId, int quantity) async {
    try {
      await _productRepository.incrementBatchQuantity(batchId, by: quantity);
    } on Exception {
      // Intentionally ignored - see doc comment.
    }
  }
}
