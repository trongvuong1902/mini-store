import 'package:flutter/foundation.dart' show visibleForTesting;

import '../../features/products/data/models/batch_entity.dart';
import '../../features/products/data/models/product_entity.dart';
import '../../objectbox.g.dart';
import 'app_metadata_entity.dart';

/// Brings stored data up to the layout the current code expects.
///
/// ObjectBox migrates *columns* by itself, but a change of shape — such as
/// splitting one table into two — is the application's job. [currentVersion]
/// records where the data has got to.
class SchemaMigration {
  /// Creates the migration over an open [store].
  const SchemaMigration(this._store);

  final Store _store;

  /// Layout the code in this build expects.
  ///
  /// * 1 — one product row per batch, before products and batches were split.
  /// * 2 — products and batches in separate tables.
  static const int currentVersion = 2;

  /// Runs every migration the stored data still needs.
  ///
  /// Safe to call on every launch: each step is guarded by the recorded
  /// version, and the whole run is one write transaction, so a crash part-way
  /// leaves the data exactly as it was rather than half-converted.
  void run() {
    _store.runInTransaction(TxMode.write, () {
      final metadata = _readMetadata();
      if (metadata.schemaVersion >= currentVersion) return;

      if (metadata.schemaVersion < 2) {
        _splitProductsAndBatches();
      }

      metadata.schemaVersion = currentVersion;
      _store.box<AppMetadataEntity>().put(metadata);
    });
  }

  /// The metadata row, created on first launch.
  ///
  /// A store that already holds products but no metadata predates versioning,
  /// so it is version 1; a genuinely empty store is already at the current
  /// version and needs no migration.
  AppMetadataEntity _readMetadata() {
    final box = _store.box<AppMetadataEntity>();
    final existing = box.getAll();
    if (existing.isNotEmpty) return existing.first;

    final hasLegacyData = _store.box<ProductEntity>().count() > 0;
    return AppMetadataEntity(schemaVersion: hasLegacyData ? 1 : currentVersion);
  }

  /// Turns each pre-split product row into a batch of a single product.
  void _splitProductsAndBatches() {
    final productBox = _store.box<ProductEntity>();
    final batchBox = _store.box<BatchEntity>();

    final plan = planSplit(productBox.getAll());

    for (final group in plan) {
      for (final id in group.discardedProductIds) {
        productBox.remove(id);
      }
      for (final batch in group.batches) {
        batchBox.put(batch);
      }
    }
  }

  /// Decides how pre-split rows become products and batches.
  ///
  /// Pure so the rule can be tested without a store: rows sharing a barcode
  /// were already batches of one item, so they collapse into the row stocked
  /// most recently — the same "identity comes from the last purchase" rule the
  /// restock form follows. A row without a barcode has nothing to be grouped
  /// with and stands alone.
  @visibleForTesting
  static List<SplitPlan> planSplit(List<ProductEntity> legacy) {
    if (legacy.isEmpty) return const [];

    final groups = <String, List<ProductEntity>>{};
    for (final row in legacy) {
      final barcode = row.barcode.trim();
      final key = barcode.isEmpty ? 'id:${row.id}' : 'barcode:$barcode';
      groups.putIfAbsent(key, () => <ProductEntity>[]).add(row);
    }

    return groups.values
        .map((rows) {
          final ordered = [...rows]
            ..sort((a, b) => stockedAt(b).compareTo(stockedAt(a)));
          final survivor = ordered.first;

          return SplitPlan(
            survivingProductId: survivor.id,
            discardedProductIds: ordered
                .skip(1)
                .map((row) => row.id)
                .toList(growable: false),
            batches: ordered
                .map(
                  (row) => BatchEntity(
                    productId: survivor.id,
                    buyPrice: row.buyPrice,
                    quantity: row.quantity,
                    inputDate: stockedAt(row),
                    createdAt: row.createdAt,
                    updatedAt: row.updatedAt,
                  ),
                )
                .toList(growable: false),
          );
        })
        .toList(growable: false);
  }

  /// When [row] entered stock, falling back to its creation time for rows
  /// written before input dates existed.
  @visibleForTesting
  static DateTime stockedAt(ProductEntity row) =>
      row.inputDate ?? row.createdAt;
}

/// What the split does to one group of pre-split rows.
@visibleForTesting
class SplitPlan {
  /// Creates a plan for one product.
  const SplitPlan({
    required this.survivingProductId,
    required this.discardedProductIds,
    required this.batches,
  });

  /// The row kept as the product, chosen as the most recently stocked.
  final int survivingProductId;

  /// Rows folded into the survivor and removed.
  final List<int> discardedProductIds;

  /// One batch per pre-split row, newest first.
  final List<BatchEntity> batches;
}
