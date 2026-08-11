import 'dart:io';

import 'package:owner_storage/core/di/injector.dart';
import 'package:owner_storage/core/services/image_storage_service.dart';

/// Registers the dependencies widget tests need from the service locator.
///
/// `ProductImage` resolves photo paths through [ImageStorageService], so any
/// test that pumps a product card or the sell dialog needs one registered.
/// The directory never has to exist: [ImageStorageService.absolutePathFor]
/// only joins strings, and `ProductImage` falls back to its placeholder for a
/// file it cannot read.
///
/// Pair with [resetTestDependencies] in `tearDown`.
void registerTestDependencies() {
  getIt.registerSingleton<ImageStorageService>(testImageStorage());
}

/// A filesystem-free [ImageStorageService] for tests that construct their own
/// dependencies instead of resolving them from the service locator.
ImageStorageService testImageStorage() =>
    ImageStorageService.withDirectory(Directory('/test/product_images'));

/// Clears everything [registerTestDependencies] put in the service locator.
Future<void> resetTestDependencies() => getIt.reset();
