import 'package:get_it/get_it.dart';

import '../../features/products/data/datasources/product_local_data_source.dart';
import '../../features/products/data/repositories/product_repository_impl.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/presentation/cubit/product_form_cubit.dart';
import '../../features/products/presentation/cubit/product_list_cubit.dart';
import '../../features/sales/data/datasources/sale_local_data_source.dart';
import '../../features/sales/data/repositories/sale_repository_impl.dart';
import '../../features/sales/domain/repositories/sale_repository.dart';
import '../../features/sales/domain/usecases/sell_product.dart';
import '../../features/sales/domain/usecases/undo_sale.dart';
import '../../features/sales/presentation/cubit/sale_history_cubit.dart';
import '../database/object_box_database.dart';
import '../database/schema_migration.dart';
import '../error/app_failure.dart';
import '../services/image_picker_service.dart';
import '../services/image_storage_service.dart';

/// The application's service locator.
final GetIt getIt = GetIt.instance;

/// Builds the object graph and makes it available through [getIt].
///
/// Must be awaited before the first widget is built: it opens the ObjectBox
/// store and prepares the product image directory, both of which are required
/// by the screens.
///
/// Throws [DatabaseFailure] when the local database cannot be opened, and
/// [ImageSaveFailedFailure] when the image directory cannot be created. The
/// caller is expected to show a recoverable error screen instead of crashing.
Future<void> configureDependencies() async {
  final database = await ObjectBoxDatabase.open();

  // Before anything reads the data, bring it up to the layout this build
  // expects. ObjectBox migrates columns on its own; a change of shape, such as
  // splitting products from their batches, is ours to perform.
  SchemaMigration(database.store).run();

  final imageStorage = await ImageStorageService.create();

  getIt
    // Infrastructure - created eagerly during startup.
    ..registerSingleton<ObjectBoxDatabase>(database)
    ..registerSingleton<ImageStorageService>(imageStorage)
    ..registerLazySingleton<ImagePickerService>(ImagePickerService.new)
    // Data sources.
    ..registerLazySingleton<ProductLocalDataSource>(
      () => ProductLocalDataSource(getIt<ObjectBoxDatabase>()),
    )
    ..registerLazySingleton<SaleLocalDataSource>(
      () => SaleLocalDataSource(getIt<ObjectBoxDatabase>()),
    )
    // Repositories, bound to their domain interfaces.
    ..registerLazySingleton<ProductRepository>(
      () => ProductRepositoryImpl(getIt<ProductLocalDataSource>()),
    )
    ..registerLazySingleton<SaleRepository>(
      () => SaleRepositoryImpl(getIt<SaleLocalDataSource>()),
    )
    // Use cases.
    ..registerLazySingleton<SellProductUseCase>(
      () => SellProductUseCase(
        getIt<ProductRepository>(),
        getIt<SaleRepository>(),
      ),
    )
    ..registerLazySingleton<UndoSaleUseCase>(
      () =>
          UndoSaleUseCase(getIt<ProductRepository>(), getIt<SaleRepository>()),
    )
    // Cubits are factories: every screen gets its own instance and disposes it.
    ..registerFactory<ProductListCubit>(
      () => ProductListCubit(
        getIt<ProductRepository>(),
        getIt<SellProductUseCase>(),
        getIt<UndoSaleUseCase>(),
        getIt<ImageStorageService>(),
      ),
    )
    ..registerFactory<ProductFormCubit>(
      () => ProductFormCubit(
        getIt<ProductRepository>(),
        getIt<ImagePickerService>(),
        getIt<ImageStorageService>(),
      ),
    )
    ..registerFactory<SaleHistoryCubit>(
      () => SaleHistoryCubit(getIt<SaleRepository>(), getIt<UndoSaleUseCase>()),
    );
}

/// Disposes the object graph.
///
/// Only used when restarting the application after a startup failure, so the
/// retry does not register the same singletons twice.
Future<void> resetDependencies() async {
  if (getIt.isRegistered<ObjectBoxDatabase>()) {
    getIt<ObjectBoxDatabase>().close();
  }
  await getIt.reset();
}
