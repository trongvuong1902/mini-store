import '../../../../core/database/object_box_database.dart';
import '../../../../objectbox.g.dart';
import '../models/sale_entity.dart';

/// Direct ObjectBox access for the sale history.
///
/// The only place in the sales feature that talks to ObjectBox. Methods are
/// synchronous because the underlying ObjectBox calls are.
class SaleLocalDataSource {
  /// Creates the data source over the application's [database].
  SaleLocalDataSource(ObjectBoxDatabase database)
    : _box = database.store.box<SaleEntity>();

  final Box<SaleEntity> _box;

  /// Emits the whole history, newest sale first, and re-emits on every change.
  Stream<List<SaleEntity>> watchAll() {
    return (_box.query()..order(SaleEntity_.soldAt, flags: Order.descending))
        .watch(triggerImmediately: true)
        .map((query) => query.find());
  }

  /// Returns the whole history, newest sale first.
  List<SaleEntity> getAll() {
    final query =
        (_box.query()..order(SaleEntity_.soldAt, flags: Order.descending))
            .build();
    try {
      return query.find();
    } finally {
      query.close();
    }
  }

  /// Writes [entity] and returns its identifier.
  int put(SaleEntity entity) => _box.put(entity);

  /// Removes the sale identified by [id].
  ///
  /// Returns `true` when a sale was actually removed.
  bool remove(int id) => _box.remove(id);
}
