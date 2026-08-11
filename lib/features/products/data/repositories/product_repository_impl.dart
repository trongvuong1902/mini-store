import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/app_failure.dart';
import '../../../../objectbox.g.dart' show ObjectBoxException;
import '../../domain/entities/batch.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/stocked_product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_data_source.dart';
import '../mappers/product_mapper.dart';

/// ObjectBox-backed implementation of [ProductRepository].
///
/// Besides mapping between persistence and domain models, this class owns the
/// invariants that must not be left to the interface: timestamps, barcode
/// uniqueness, and the rule that a product keeps at least one batch.
class ProductRepositoryImpl implements ProductRepository {
  /// Creates the repository.
  ///
  /// [now] is injectable so timestamp behaviour can be pinned in tests.
  ProductRepositoryImpl(this._dataSource, {DateTime Function()? now})
    : _now = now ?? DateTime.now;

  final ProductLocalDataSource _dataSource;
  final DateTime Function() _now;

  @override
  Stream<List<StockedProduct>> watchStock() =>
      _dataSource.watchChanges().map((_) => _readStock());

  @override
  Future<List<StockedProduct>> getStock() async => _guard(_readStock);

  @override
  Future<StockedProduct?> findById(int productId) async {
    return _guard(() {
      final product = _dataSource.getProduct(productId);
      if (product == null) return null;
      return StockedProduct(
        product: product.toDomain(),
        batches: _dataSource.getBatchesFor(productId).toDomainList(),
      );
    });
  }

  @override
  Future<StockedProduct?> findByBarcode(String barcode) async {
    final normalized = barcode.trim();
    if (normalized.isEmpty) return null;

    return _guard(() {
      final product = _dataSource.getProductByBarcode(normalized);
      if (product == null) return null;
      return StockedProduct(
        product: product.toDomain(),
        batches: _dataSource.getBatchesFor(product.id).toDomainList(),
      );
    });
  }

  @override
  Future<Product> saveProduct(Product product) async {
    return _guard(() {
      final barcode = product.barcode.trim();

      // One barcode is one product: restocking adds a batch, so a second
      // product on the same code can only be a mistake.
      if (barcode.isNotEmpty) {
        final conflict = _dataSource.getProductByBarcode(barcode);
        if (conflict != null && conflict.id != product.id) {
          throw DuplicateBarcodeFailure(
            existingProductId: conflict.id,
            existingProductName: conflict.name,
          );
        }
      }

      final timestamp = _now();
      final normalized = product.copyWith(
        barcode: barcode,
        name: product.name.trim(),
        createdAt: product.isNew ? timestamp : product.createdAt,
        updatedAt: timestamp,
      );

      final id = _dataSource.putProduct(normalized.toEntity());
      return normalized.copyWith(id: id);
    });
  }

  @override
  Future<void> deleteProduct(int productId) async =>
      _guard(() => _dataSource.removeProductWithBatches(productId));

  @override
  Future<Batch> saveBatch(Batch batch) async {
    return _guard(() {
      final timestamp = _now();
      final normalized = batch.copyWith(
        quantity: batch.quantity < 0 ? 0 : batch.quantity,
        createdAt: batch.isNew ? timestamp : batch.createdAt,
        updatedAt: timestamp,
      );

      final id = _dataSource.putBatch(normalized.toEntity());
      _touchProduct(batch.productId, timestamp);
      return normalized.copyWith(id: id);
    });
  }

  @override
  Future<void> deleteBatch(int batchId) async {
    return _guard(() {
      final batch = _dataSource.getBatch(batchId);
      if (batch == null) throw const BatchNotFoundFailure();

      final siblings = _dataSource.getBatchesFor(batch.productId);
      if (siblings.length <= 1) throw const LastBatchFailure();

      _dataSource.removeBatch(batchId);
      _touchProduct(batch.productId, _now());
    });
  }

  @override
  Future<Batch> decrementBatchQuantity(
    int batchId, {
    int by = kDefaultSellQuantity,
  }) async {
    return _guard(() {
      final updated = _dataSource.updateBatchInTransaction(batchId, (entity) {
        // Throwing aborts the ObjectBox transaction, so a sale that runs out
        // of stock leaves the stored quantity untouched.
        if (entity.quantity < by) throw const OutOfStockFailure();
        entity.quantity -= by;
        entity.updatedAt = _now();
      });
      if (updated == null) throw const BatchNotFoundFailure();
      _touchProduct(updated.productId, _now());
      return updated.toDomain();
    });
  }

  @override
  Future<Batch> incrementBatchQuantity(
    int batchId, {
    int by = kDefaultSellQuantity,
  }) async {
    return _guard(() {
      final updated = _dataSource.updateBatchInTransaction(batchId, (entity) {
        entity.quantity += by;
        entity.updatedAt = _now();
      });
      if (updated == null) throw const BatchNotFoundFailure();
      _touchProduct(updated.productId, _now());
      return updated.toDomain();
    });
  }

  /// Reads every product with its batches, most recently modified first.
  ///
  /// Both tables are read once and joined in memory: the inventory is small,
  /// and a batch query per product would be far more round trips.
  List<StockedProduct> _readStock() {
    final batchesByProduct = <int, List<Batch>>{};
    for (final entity in _dataSource.getAllBatches()) {
      batchesByProduct
          .putIfAbsent(entity.productId, () => <Batch>[])
          .add(entity.toDomain());
    }

    return _dataSource
        .getAllProducts()
        .map(
          (entity) => StockedProduct(
            product: entity.toDomain(),
            batches: batchesByProduct[entity.id] ?? const [],
          ),
        )
        .toList(growable: false);
  }

  /// Marks a product as modified so the home list reorders on a batch change.
  void _touchProduct(int productId, DateTime timestamp) {
    final entity = _dataSource.getProduct(productId);
    if (entity == null) return;
    entity.updatedAt = timestamp;
    _dataSource.putProduct(entity);
  }

  /// Runs [action], translating storage errors into [AppFailure]s.
  T _guard<T>(T Function() action) {
    try {
      return action();
    } on ObjectBoxException catch (error) {
      throw DatabaseFailure(debugMessage: error.toString());
    } on Exception catch (error) {
      throw AppFailure.from(error);
    }
  }
}
