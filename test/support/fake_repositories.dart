import 'package:owner_storage/core/error/app_failure.dart';
import 'package:owner_storage/features/products/domain/entities/batch.dart';
import 'package:owner_storage/features/products/domain/entities/product.dart';
import 'package:owner_storage/features/products/domain/entities/stocked_product.dart';
import 'package:owner_storage/features/products/domain/repositories/product_repository.dart';
import 'package:owner_storage/features/sales/domain/entities/sale.dart';
import 'package:owner_storage/features/sales/domain/repositories/sale_repository.dart';

/// In-memory [ProductRepository] holding a single product and its batches.
///
/// Tracks every write, which is how the sell tests prove that a discounted sale
/// does *not* reprice the product, and the batch tests prove what was stored.
class FakeProductRepository implements ProductRepository {
  /// Creates the fake around one product and its batches.
  FakeProductRepository({required this.product, List<Batch>? batches})
    : batches = batches ?? <Batch>[];

  /// The product the fake serves and mutates.
  Product product;

  /// Its batches, oldest input date first.
  List<Batch> batches;

  /// Set to `false` to simulate the product having been deleted.
  bool exists = true;

  /// Products passed to [saveProduct], in call order.
  final List<Product> savedProducts = <Product>[];

  /// Batches passed to [saveBatch], in call order.
  final List<Batch> savedBatches = <Batch>[];

  /// Batch identifiers passed to [deleteBatch], in call order.
  final List<int> deletedBatchIds = <int>[];

  /// Convenience accessor for the total stock across batches.
  int get stock => batches.fold(0, (sum, batch) => sum + batch.quantity);

  StockedProduct get _stocked =>
      StockedProduct(product: product, batches: batches);

  Batch _batchOrThrow(int batchId) {
    final index = batches.indexWhere((batch) => batch.id == batchId);
    if (index < 0) throw const BatchNotFoundFailure();
    return batches[index];
  }

  void _replace(Batch batch) {
    final index = batches.indexWhere((candidate) => candidate.id == batch.id);
    if (index < 0) {
      batches = [...batches, batch];
    } else {
      batches = [...batches]..[index] = batch;
    }
  }

  @override
  Stream<List<StockedProduct>> watchStock() =>
      Stream.value(exists ? [_stocked] : const []);

  @override
  Future<List<StockedProduct>> getStock() async =>
      exists ? [_stocked] : const [];

  @override
  Future<StockedProduct?> findById(int productId) async =>
      exists && product.id == productId ? _stocked : null;

  @override
  Future<StockedProduct?> findByBarcode(String barcode) async =>
      exists && product.barcode == barcode && barcode.isNotEmpty
      ? _stocked
      : null;

  @override
  Future<Product> saveProduct(Product product) async {
    savedProducts.add(product);
    final stored = product.copyWith(id: product.id == 0 ? 1 : product.id);
    this.product = stored;
    return stored;
  }

  @override
  Future<void> deleteProduct(int productId) async {
    exists = false;
    batches = <Batch>[];
  }

  @override
  Future<Batch> saveBatch(Batch batch) async {
    savedBatches.add(batch);
    final stored = batch.copyWith(
      id: batch.id == 0 ? batches.length + 1 : batch.id,
    );
    _replace(stored);
    return stored;
  }

  @override
  Future<void> deleteBatch(int batchId) async {
    _batchOrThrow(batchId);
    if (batches.length <= 1) throw const LastBatchFailure();
    deletedBatchIds.add(batchId);
    batches = batches.where((batch) => batch.id != batchId).toList();
  }

  @override
  Future<Batch> decrementBatchQuantity(int batchId, {int by = 1}) async {
    if (!exists) throw const ProductNotFoundFailure();
    final batch = _batchOrThrow(batchId);
    if (batch.quantity < by) throw const OutOfStockFailure();
    final updated = batch.copyWith(quantity: batch.quantity - by);
    _replace(updated);
    return updated;
  }

  @override
  Future<Batch> incrementBatchQuantity(int batchId, {int by = 1}) async {
    if (!exists) throw const ProductNotFoundFailure();
    final batch = _batchOrThrow(batchId);
    final updated = batch.copyWith(quantity: batch.quantity + by);
    _replace(updated);
    return updated;
  }
}

/// In-memory [SaleRepository] recording what was written and deleted.
class FakeSaleRepository implements SaleRepository {
  /// Sales passed to [record], in call order.
  final List<Sale> recorded = <Sale>[];

  /// Identifiers passed to [delete], in call order.
  final List<int> deletedIds = <int>[];

  /// Set to `true` to make [record] fail.
  bool failOnRecord = false;

  /// Set to `true` to make [delete] fail.
  bool failOnDelete = false;

  @override
  Future<void> delete(int id) async {
    if (failOnDelete) throw const DatabaseFailure(debugMessage: 'test');
    deletedIds.add(id);
  }

  @override
  Future<List<Sale>> getSales() async => recorded;

  @override
  Future<Sale> record(Sale sale) async {
    if (failOnRecord) throw const DatabaseFailure(debugMessage: 'test');
    final stored = sale.copyWith(id: recorded.length + 1);
    recorded.add(stored);
    return stored;
  }

  @override
  Stream<List<Sale>> watchSales() => Stream.value(recorded);
}
