import 'dart:io';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:image_picker/image_picker.dart' show XFile;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../constants/app_constants.dart';
import '../error/app_failure.dart';

/// Stores product photos on the device and resolves them back to files.
///
/// Only the *file name* of a photo is written to the database. Absolute paths
/// must never be persisted: on iOS the application container is relocated on
/// every install and update, which would silently invalidate every stored path.
/// [absolutePathFor] rebuilds the full path against the container's current
/// location instead.
///
/// The service resolves the documents directory once in [create], which lets
/// [absolutePathFor] stay synchronous and therefore usable straight from a
/// widget's `build` method.
class ImageStorageService {
  ImageStorageService._(this._directory);

  /// Creates a service over [directory] without touching the filesystem.
  ///
  /// Widget tests need an instance registered in the service locator because
  /// `ProductImage` resolves paths through it, but [create] reaches for the
  /// documents directory through a platform channel that tests do not have.
  /// [absolutePathFor] only joins strings, so a directory that does not exist
  /// is harmless.
  @visibleForTesting
  factory ImageStorageService.withDirectory(Directory directory) =>
      ImageStorageService._(directory);

  final Directory _directory;

  /// Monotonic counter guaranteeing unique file names even when two photos are
  /// saved within the same microsecond.
  int _sequence = 0;

  /// Creates the service and its backing directory.
  ///
  /// Throws [ImageSaveFailedFailure] when the directory cannot be created.
  static Future<ImageStorageService> create() async {
    try {
      final documentsDirectory = await getApplicationDocumentsDirectory();
      final directory = Directory(
        p.join(documentsDirectory.path, kProductImagesDirectoryName),
      );
      if (!directory.existsSync()) {
        await directory.create(recursive: true);
      }
      return ImageStorageService._(directory);
    } on FileSystemException catch (error) {
      throw ImageSaveFailedFailure(debugMessage: error.toString());
    }
  }

  /// Returns the absolute path of the stored photo called [fileName].
  ///
  /// Returns `null` when [fileName] is `null` or empty. The file is *not*
  /// checked for existence — callers render the image with an error fallback,
  /// which keeps this method synchronous.
  String? absolutePathFor(String? fileName) {
    if (fileName == null || fileName.isEmpty) return null;
    return p.join(_directory.path, fileName);
  }

  /// Copies [source] into the managed directory and returns its file name.
  ///
  /// Throws [ImageSaveFailedFailure] when the photo cannot be copied.
  Future<String> persist(XFile source) async {
    try {
      final extension = _extensionOf(source.path);
      final fileName =
          '${DateTime.now().microsecondsSinceEpoch}_${_sequence++}$extension';
      final destination = File(p.join(_directory.path, fileName));
      await destination.writeAsBytes(await source.readAsBytes(), flush: true);
      return fileName;
    } on FileSystemException catch (error) {
      throw ImageSaveFailedFailure(debugMessage: error.toString());
    }
  }

  /// Deletes the stored photo called [fileName], if it still exists.
  ///
  /// Missing files are ignored: an orphaned reference is not worth failing a
  /// product update over.
  Future<void> delete(String? fileName) async {
    final path = absolutePathFor(fileName);
    if (path == null) return;
    try {
      final file = File(path);
      if (file.existsSync()) {
        await file.delete();
      }
    } on FileSystemException {
      // Deleting a cached thumbnail is best-effort; never surface this.
    }
  }

  /// Returns the lowercase extension of [path], defaulting to `.jpg`.
  String _extensionOf(String path) {
    final extension = p.extension(path).toLowerCase();
    if (extension.isEmpty || extension.length > 5) return '.jpg';
    return extension;
  }
}
