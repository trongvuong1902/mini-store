import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../objectbox.g.dart';
import '../constants/app_constants.dart';
import '../error/app_failure.dart';

/// Owns the ObjectBox [Store] for the whole application.
///
/// Exactly one instance exists, created during startup by
/// `bootstrapDependencies` and registered in the service
/// locator. Feature data sources obtain their boxes from [store]; this class
/// stays deliberately free of feature-specific types so `core` never depends on
/// `features`.
class ObjectBoxDatabase {
  const ObjectBoxDatabase._(this.store, this.directoryPath);

  /// The open ObjectBox store backing every box in the application.
  final Store store;

  /// Absolute path of the directory holding the store's data files.
  final String directoryPath;

  /// Opens (or re-attaches to) the application's ObjectBox store.
  ///
  /// Throws [DatabaseFailure] when the store cannot be opened — for example
  /// when the device is out of storage or the database files are corrupt. The
  /// caller is expected to show a recoverable error screen rather than let the
  /// application crash.
  ///
  /// On hot restart the Dart isolate is replaced while the native store stays
  /// open, so a plain `openStore` would fail. [Store.isOpen] detects that case
  /// and [Store.attach] reuses the already-open native store.
  static Future<ObjectBoxDatabase> open() async {
    try {
      final documentsDirectory = await getApplicationDocumentsDirectory();
      final directoryPath = p.join(
        documentsDirectory.path,
        kObjectBoxDirectoryName,
      );

      final store = Store.isOpen(directoryPath)
          ? Store.attach(getObjectBoxModel(), directoryPath)
          : await openStore(directory: directoryPath);

      return ObjectBoxDatabase._(store, directoryPath);
    } on ObjectBoxException catch (error) {
      throw DatabaseFailure(debugMessage: error.toString());
    } on FileSystemException catch (error) {
      throw DatabaseFailure(debugMessage: error.toString());
    } on Exception catch (error) {
      throw DatabaseFailure(debugMessage: error.toString());
    }
  }

  /// Closes the store.
  ///
  /// Only called when tearing the application down; the store is meant to stay
  /// open for the whole lifetime of the process.
  void close() => store.close();
}
