import 'dart:async';

import '../../../../core/database/object_box_database.dart';
import '../../../../objectbox.g.dart';
import '../models/batch_entity.dart';
import '../models/product_entity.dart';

/// Direct ObjectBox access for products and their batches.
///
/// The only place in the products feature that talks to ObjectBox. Every method
/// is synchronous because the ObjectBox native calls are — the asynchronous
/// repository API is layered on top, not faked here.
class ProductLocalDataSource {
  /// Creates the data source over the application's [database].
  ProductLocalDataSource(ObjectBoxDatabase database)
    : _store = database.store,
      _products = database.store.box<ProductEntity>(),
      _batches = database.store.box<BatchEntity>();

  final Store _store;
  final Box<ProductEntity> _products;
  final Box<BatchEntity> _batches;

  /// Emits whenever a product **or** a batch changes.
  ///
  /// Both matter to the home list: editing a batch changes a row's stock and
  /// average cost without touching the product row at all.
  Stream<void> watchChanges() {
    final products = _store.watch<ProductEntity>();
    final batches = _store.watch<BatchEntity>();
    final controller = StreamController<void>();

    late final StreamSubscription<void> productSub;
    late final StreamSubscription<void> batchSub;

    controller
      ..onListen = () {
        productSub = products.listen(controller.add);
        batchSub = batches.listen(controller.add);
        controller.add(null);
      }
      ..onCancel = () async {
        await productSub.cancel();
        await batchSub.cancel();
      };

    return controller.stream;
  }

  /// Returns every product, most recently modified first.
  List<ProductEntity> getAllProducts() {
    final query =
        (_products.query()
              ..order(ProductEntity_.updatedAt, flags: Order.descending))
            .build();
    try {
      return query.find();
    } finally {
      query.close();
    }
  }

  /// Returns the product identified by [id], or `null`.
  ProductEntity? getProduct(int id) => _products.get(id);

  /// Returns the product carrying [barcode], or `null`.
  ProductEntity? getProductByBarcode(String barcode) {
    final query = _products
        .query(ProductEntity_.barcode.equals(barcode))
        .build();
    try {
      return query.findFirst();
    } finally {
      query.close();
    }
  }

  /// Returns every batch, oldest input date first.
  ///
  /// Read in one go and grouped in memory: the whole inventory is small, and a
  /// query per product would be far more round trips.
  List<BatchEntity> getAllBatches() {
    final query = (_batches.query()..order(BatchEntity_.inputDate)).build();
    try {
      return query.find();
    } finally {
      query.close();
    }
  }

  /// Returns the batches of product [productId], oldest input date first.
  List<BatchEntity> getBatchesFor(int productId) {
    final query = (_batches.query(
      BatchEntity_.productId.equals(productId),
    )..order(BatchEntity_.inputDate)).build();
    try {
      return query.find();
    } finally {
      query.close();
    }
  }

  /// Returns the batch identified by [id], or `null`.
  BatchEntity? getBatch(int id) => _batches.get(id);

  /// Writes [entity] and returns its identifier.
  int putProduct(ProductEntity entity) => _products.put(entity);

  /// Writes [entity] and returns its identifier.
  int putBatch(BatchEntity entity) => _batches.put(entity);

  /// Removes a product together with every batch of it.
  ///
  /// One transaction, so a product can never be left with orphaned batches.
  void removeProductWithBatches(int productId) {
    _store.runInTransaction(TxMode.write, () {
      for (final batch in getBatchesFor(productId)) {
        _batches.remove(batch.id);
      }
      _products.remove(productId);
    });
  }

  /// Removes the batch identified by [id].
  ///
  /// Returns `true` when a batch was actually removed.
  bool removeBatch(int id) => _batches.remove(id);

  /// Applies [update] to the batch identified by [id] inside a single write
  /// transaction and returns the stored result.
  ///
  /// Returns `null` when the batch does not exist. Running the read and the
  /// write in one transaction is what makes a stock decrement safe against
  /// concurrent sales.
  BatchEntity? updateBatchInTransaction(
    int id,
    void Function(BatchEntity entity) update,
  ) {
    return _store.runInTransaction(TxMode.write, () {
      final entity = _batches.get(id);
      if (entity == null) return null;
      update(entity);
      _batches.put(entity);
      return entity;
    });
  }
}
