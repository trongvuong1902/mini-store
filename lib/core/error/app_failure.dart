import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_failure.freezed.dart';

/// Every recoverable error the application can surface to the user.
///
/// Repositories and services translate low-level exceptions (ObjectBox errors,
/// platform channel errors, filesystem errors) into one of these cases, so the
/// presentation layer never has to know about the underlying implementation.
///
/// [AppFailure] implements [Exception] so it can be thrown directly from the
/// data layer and caught as a single type by cubits.
///
/// The `debugMessage` carried by some cases is for logs only — it is never
/// shown to the user. User-facing text comes from
/// `AppFailureL10n.describe`.
@freezed
sealed class AppFailure with _$AppFailure implements Exception {
  const AppFailure._();

  /// The local database could not be opened, read or written.
  const factory AppFailure.database({String? debugMessage}) = DatabaseFailure;

  /// The referenced product no longer exists.
  const factory AppFailure.productNotFound() = ProductNotFoundFailure;

  /// The referenced batch no longer exists.
  const factory AppFailure.batchNotFound() = BatchNotFoundFailure;

  /// The last batch of a product cannot be removed.
  ///
  /// A product with no batches has no stock and no cost, so it would sit in the
  /// list saying nothing. Deleting the product is the way to get rid of it.
  const factory AppFailure.lastBatch() = LastBatchFailure;

  /// Another product already carries the barcode being saved.
  ///
  /// Carries the conflicting product so the interface can offer to open it.
  const factory AppFailure.duplicateBarcode({
    required int existingProductId,
    required String existingProductName,
  }) = DuplicateBarcodeFailure;

  /// The product cannot be sold because its stock has run out.
  const factory AppFailure.outOfStock() = OutOfStockFailure;

  /// The product cannot be sold because nobody has set a price for it yet.
  const factory AppFailure.notPriced() = NotPricedFailure;

  /// The user denied access to the camera.
  const factory AppFailure.cameraPermissionDenied() =
      CameraPermissionDeniedFailure;

  /// The user denied access to the photo library.
  const factory AppFailure.photoPermissionDenied() =
      PhotoPermissionDeniedFailure;

  /// No usable camera is available on this device.
  const factory AppFailure.cameraUnavailable() = CameraUnavailableFailure;

  /// Barcode scanning is not supported on this device.
  const factory AppFailure.scannerUnsupported() = ScannerUnsupportedFailure;

  /// A photo request is already in flight; the platform allows only one.
  const factory AppFailure.imagePickerBusy() = ImagePickerBusyFailure;

  /// The selected photo could not be copied into local storage.
  const factory AppFailure.imageSaveFailed({String? debugMessage}) =
      ImageSaveFailedFailure;

  /// An error that does not map onto any of the cases above.
  const factory AppFailure.unknown({String? debugMessage}) = UnknownFailure;

  /// Wraps [error] into an [AppFailure], passing existing failures through.
  ///
  /// Use this at the boundary of any `catch` block so a failure raised deeper
  /// in the stack is not re-wrapped as [UnknownFailure].
  static AppFailure from(Object error) {
    if (error is AppFailure) return error;
    return AppFailure.unknown(debugMessage: error.toString());
  }
}
