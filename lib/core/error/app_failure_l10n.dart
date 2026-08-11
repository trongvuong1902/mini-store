import '../../l10n/gen/app_localizations.dart';
import 'app_failure.dart';

/// Translates an [AppFailure] into text the user can act on.
///
/// Keeping this mapping in one extension — rather than spreading `switch`
/// statements across screens — guarantees that every failure case has a
/// message, because the switches below are exhaustive over the sealed type and
/// will stop compiling if a new case is added without being translated.
extension AppFailureL10n on AppFailure {
  /// A one-line explanation of what went wrong.
  String describe(AppLocalizations l10n) => switch (this) {
    DatabaseFailure() => l10n.errorDatabaseMessage,
    ProductNotFoundFailure() => l10n.errorProductNotFound,
    BatchNotFoundFailure() => l10n.errorBatchNotFound,
    LastBatchFailure() => l10n.errorLastBatch,
    DuplicateBarcodeFailure(:final existingProductName) =>
      l10n.snackBarcodeExists(existingProductName),
    OutOfStockFailure() => l10n.errorOutOfStock,
    NotPricedFailure() => l10n.errorNotPriced,
    CameraPermissionDeniedFailure() => l10n.errorCameraPermissionMessage,
    PhotoPermissionDeniedFailure() => l10n.errorPhotoPermissionMessage,
    CameraUnavailableFailure() => l10n.errorCameraUnavailable,
    ScannerUnsupportedFailure() => l10n.errorScannerUnsupportedMessage,
    ImagePickerBusyFailure() => l10n.errorImagePickerBusy,
    ImageSaveFailedFailure() => l10n.errorImageSaveFailed,
    UnknownFailure() => l10n.errorGeneric,
  };

  /// A short heading for failures that deserve a dialog rather than a snack
  /// bar, or `null` when a snack bar is enough.
  ///
  /// Permission problems get a dialog because the user has to leave the
  /// application to resolve them.
  String? title(AppLocalizations l10n) => switch (this) {
    DatabaseFailure() => l10n.errorDatabaseTitle,
    CameraPermissionDeniedFailure() => l10n.errorCameraPermissionTitle,
    PhotoPermissionDeniedFailure() => l10n.errorPhotoPermissionTitle,
    ScannerUnsupportedFailure() => l10n.errorScannerUnsupportedTitle,
    ProductNotFoundFailure() ||
    BatchNotFoundFailure() ||
    LastBatchFailure() ||
    DuplicateBarcodeFailure() ||
    OutOfStockFailure() ||
    NotPricedFailure() ||
    CameraUnavailableFailure() ||
    ImagePickerBusyFailure() ||
    ImageSaveFailedFailure() ||
    UnknownFailure() => null,
  };

  /// Whether this failure should interrupt the user with a dialog.
  bool get requiresDialog => switch (this) {
    CameraPermissionDeniedFailure() ||
    PhotoPermissionDeniedFailure() ||
    DatabaseFailure() => true,
    _ => false,
  };
}
