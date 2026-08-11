import '../../../../core/error/app_failure.dart';
import '../entities/sale.dart';

/// Read and write access to the sale history.
///
/// Implementations translate storage errors into [AppFailure].
abstract interface class SaleRepository {
  /// Emits the whole sale history, newest sale first, and re-emits whenever a
  /// sale is recorded.
  ///
  /// The stream never completes; cancel the subscription to stop observing.
  Stream<List<Sale>> watchSales();

  /// Returns the whole sale history, newest sale first.
  Future<List<Sale>> getSales();

  /// Appends [sale] to the history and returns it with its assigned id.
  ///
  /// Throws [DatabaseFailure] when the write fails.
  Future<Sale> record(Sale sale);

  /// Removes the sale identified by [id].
  ///
  /// Used to undo a sale whose stock decrement could not be completed.
  Future<void> delete(int id);
}
