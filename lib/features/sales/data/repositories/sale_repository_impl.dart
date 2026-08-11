import '../../../../core/error/app_failure.dart';
import '../../../../objectbox.g.dart' show ObjectBoxException;
import '../../domain/entities/sale.dart';
import '../../domain/repositories/sale_repository.dart';
import '../datasources/sale_local_data_source.dart';
import '../mappers/sale_mapper.dart';

/// ObjectBox-backed implementation of [SaleRepository].
class SaleRepositoryImpl implements SaleRepository {
  /// Creates the repository.
  const SaleRepositoryImpl(this._dataSource);

  final SaleLocalDataSource _dataSource;

  @override
  Stream<List<Sale>> watchSales() =>
      _dataSource.watchAll().map((entities) => entities.toDomainList());

  @override
  Future<List<Sale>> getSales() async =>
      _guard(() => _dataSource.getAll().toDomainList());

  @override
  Future<Sale> record(Sale sale) async {
    return _guard(() {
      final id = _dataSource.put(sale.toEntity());
      return sale.copyWith(id: id);
    });
  }

  @override
  Future<void> delete(int id) async => _guard(() => _dataSource.remove(id));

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
