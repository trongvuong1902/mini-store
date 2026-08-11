import '../../../../core/error/app_failure.dart';
import '../entities/batch.dart';
import '../entities/product.dart';
import '../entities/stocked_product.dart';

/// Read and write access to the inventory.
///
/// A product is its identity and sell price; a batch is one purchase of it.
/// Implementations translate storage errors into [AppFailure], so callers only
/// ever have to handle that one exception type.
abstract interface class ProductRepository {
  /// Emits the whole inventory and re-emits whenever a product **or** a batch
  /// changes, so a batch edit refreshes the row it belongs to.
  ///
  /// The stream never completes; cancel the subscription to stop observing.
  Stream<List<StockedProduct>> watchStock();

  /// Returns the whole inventory, most recently modified product first.
  Future<List<StockedProduct>> getStock();

  /// Returns the product identified by [productId] with its batches, or `null`.
  Future<StockedProduct?> findById(int productId);

  /// Returns the product carrying [barcode] with its batches, or `null`.
  ///
  /// One barcode identifies one product; restocking adds a batch rather than a
  /// second product. A blank [barcode] always resolves to `null`.
  Future<StockedProduct?> findByBarcode(String barcode);

  /// Inserts [product] when its id is `0`, otherwise updates it in place.
  ///
  /// Throws [DuplicateBarcodeFailure] when another product already carries the
  /// same non-empty barcode, and [DatabaseFailure] when the write fails.
  Future<Product> saveProduct(Product product);

  /// Removes a product and every batch of it.
  ///
  /// The sale history is left untouched: past sales keep their own copy of the
  /// product details.
  Future<void> deleteProduct(int productId);

  /// Inserts [batch] when its id is `0`, otherwise updates it in place.
  Future<Batch> saveBatch(Batch batch);

  /// Removes the batch identified by [batchId].
  ///
  /// Throws [LastBatchFailure] when it is the product's only batch: a product
  /// with no batches has no cost and no stock, and would be invisible.
  Future<void> deleteBatch(int batchId);

  /// Reduces the stock of batch [batchId] by [by] units and returns the result.
  ///
  /// Throws [BatchNotFoundFailure] when the batch is gone and
  /// [OutOfStockFailure] when it does not hold [by] units any more. The read
  /// and the write happen inside one transaction, so two concurrent sales can
  /// never drive the stock below zero.
  Future<Batch> decrementBatchQuantity(int batchId, {int by = 1});

  /// Adds [by] units back to batch [batchId] and returns the result.
  ///
  /// Used to undo a sale.
  Future<Batch> incrementBatchQuantity(int batchId, {int by = 1});
}
