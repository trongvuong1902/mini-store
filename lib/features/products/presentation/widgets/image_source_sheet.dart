import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../l10n/gen/app_localizations.dart';

/// Bottom sheet asking where a product photo should come from.
class ImageSourceSheet extends StatelessWidget {
  /// Creates the sheet.
  const ImageSourceSheet({required this.canRemove, super.key});

  /// Whether the product already has a photo that can be removed.
  final bool canRemove;

  /// Shows the sheet and resolves to the chosen source.
  ///
  /// Resolves to `null` when the sheet is dismissed without a choice, and to
  /// [ImageSourceChoice.remove] when the user asked to detach the photo.
  static Future<ImageSourceChoice?> show(
    BuildContext context, {
    required bool canRemove,
  }) {
    return showModalBottomSheet<ImageSourceChoice>(
      context: context,
      showDragHandle: true,
      builder: (context) => ImageSourceSheet(canRemove: canRemove),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              l10n.sheetPhotoSourceTitle,
              style: theme.textTheme.titleMedium,
            ),
          ),
          ListTile(
            leading: const Icon(Icons.photo_camera_outlined),
            title: Text(l10n.actionTakePhoto),
            onTap: () =>
                Navigator.of(context).pop(const ImageSourceChoice.camera()),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: Text(l10n.actionChooseFromGallery),
            onTap: () =>
                Navigator.of(context).pop(const ImageSourceChoice.gallery()),
          ),
          if (canRemove)
            ListTile(
              leading: Icon(
                Icons.delete_outline,
                color: theme.colorScheme.error,
              ),
              title: Text(
                l10n.actionRemovePhoto,
                style: TextStyle(color: theme.colorScheme.error),
              ),
              onTap: () =>
                  Navigator.of(context).pop(const ImageSourceChoice.remove()),
            ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

/// What the user picked in an [ImageSourceSheet].
///
/// A plain sealed class rather than an enum, because "remove" is not an
/// [ImageSource] and folding it into one would force every call site to
/// re-derive the distinction.
sealed class ImageSourceChoice {
  const ImageSourceChoice();

  /// Take a new photo with the camera.
  const factory ImageSourceChoice.camera() = _CameraChoice;

  /// Pick an existing photo from the gallery.
  const factory ImageSourceChoice.gallery() = _GalleryChoice;

  /// Detach the current photo.
  const factory ImageSourceChoice.remove() = _RemoveChoice;

  /// The `image_picker` source this choice maps to, or `null` for
  /// [ImageSourceChoice.remove].
  ImageSource? get source => switch (this) {
    _CameraChoice() => ImageSource.camera,
    _GalleryChoice() => ImageSource.gallery,
    _RemoveChoice() => null,
  };
}

class _CameraChoice extends ImageSourceChoice {
  const _CameraChoice();
}

class _GalleryChoice extends ImageSourceChoice {
  const _GalleryChoice();
}

class _RemoveChoice extends ImageSourceChoice {
  const _RemoveChoice();
}
