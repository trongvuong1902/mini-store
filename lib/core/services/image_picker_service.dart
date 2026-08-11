import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../constants/app_constants.dart';
import '../error/app_failure.dart';

/// Wraps `image_picker` and turns its platform errors into [AppFailure]s.
///
/// The plugin requests camera and photo-library permissions natively, so the
/// application does not bundle a separate permission package. What it must do
/// is react sensibly when the user says no — that translation happens here, in
/// one place, instead of being repeated at every call site.
class ImagePickerService {
  /// Creates the service, optionally with an injected [ImagePicker] for tests.
  ImagePickerService({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  /// Picks a single photo from [source].
  ///
  /// Returns `null` when the user cancels the picker without choosing a photo.
  ///
  /// Throws [CameraPermissionDeniedFailure], [PhotoPermissionDeniedFailure],
  /// [CameraUnavailableFailure] or [ImagePickerBusyFailure] when the platform
  /// refuses the request.
  Future<XFile?> pick(ImageSource source) async {
    try {
      return await _picker.pickImage(
        source: source,
        maxWidth: kProductImageMaxWidth,
        imageQuality: kProductImageQuality,
        preferredCameraDevice: CameraDevice.rear,
      );
    } on PlatformException catch (error) {
      throw _mapPlatformException(error, source);
    }
  }

  /// Maps an `image_picker` platform error code onto an [AppFailure].
  ///
  /// The codes are defined by the plugin's Android and iOS implementations.
  AppFailure _mapPlatformException(
    PlatformException error,
    ImageSource source,
  ) {
    switch (error.code) {
      case 'camera_access_denied':
        return const CameraPermissionDeniedFailure();
      case 'photo_access_denied':
        return const PhotoPermissionDeniedFailure();
      case 'no_available_camera':
        return const CameraUnavailableFailure();
      case 'multiple_request':
        return const ImagePickerBusyFailure();
      case 'invalid_source':
        return const UnknownFailure(debugMessage: 'invalid_source');
      default:
        // Older plugin versions report a bare "denied" code without saying
        // which permission was refused; infer it from the requested source.
        if (error.code.contains('denied')) {
          return source == ImageSource.camera
              ? const CameraPermissionDeniedFailure()
              : const PhotoPermissionDeniedFailure();
        }
        return UnknownFailure(debugMessage: '${error.code}: ${error.message}');
    }
  }
}
