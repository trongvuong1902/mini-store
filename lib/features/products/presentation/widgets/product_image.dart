import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../core/di/injector.dart';
import '../../../../core/services/image_storage_service.dart';

/// A square thumbnail of a product photo, with a placeholder fallback.
///
/// Photos are stored by file name, so the absolute path is resolved through
/// [ImageStorageService] at build time. A file that has gone missing — deleted
/// by the user, or lost when restoring a backup — renders the placeholder
/// instead of a broken image.
class ProductImage extends StatelessWidget {
  /// Creates a product thumbnail.
  const ProductImage({required this.fileName, this.size = 64, super.key});

  /// File name stored on the product, or `null` when it has no photo.
  final String? fileName;

  /// Width and height of the thumbnail.
  final double size;

  @override
  Widget build(BuildContext context) {
    final path = getIt<ImageStorageService>().absolutePathFor(fileName);

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: size,
        height: size,
        child: path == null
            ? _Placeholder(size: size)
            : Image.file(
                File(path),
                width: size,
                height: size,
                fit: BoxFit.cover,
                cacheWidth: (size * MediaQuery.devicePixelRatioOf(context))
                    .round(),
                errorBuilder: (context, error, stackTrace) =>
                    _Placeholder(size: size),
              ),
      ),
    );
  }
}

/// Neutral stand-in shown when a product has no usable photo.
class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: size,
      height: size,
      color: colorScheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: Icon(
        Icons.local_drink_outlined,
        size: size * 0.45,
        color: colorScheme.onSurfaceVariant,
      ),
    );
  }
}
