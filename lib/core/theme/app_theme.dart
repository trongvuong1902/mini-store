import 'package:flutter/material.dart';

/// Material 3 themes for the application.
///
/// Both themes are generated from a single seed colour so light and dark stay
/// in sync, and only the handful of component defaults that the screens
/// actually rely on are overridden. Everything else is intentionally left at
/// the Material 3 defaults.
abstract final class AppTheme {
  /// Seed colour the light and dark colour schemes are derived from.
  static const Color seedColor = Color(0xFF00696D);

  /// Corner radius shared by cards, fields and dialogs.
  static const double cornerRadius = 12;

  /// Theme used when the platform requests a light appearance.
  static ThemeData get light => _build(Brightness.light);

  /// Theme used when the platform requests a dark appearance.
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
    );

    return ThemeData(
      colorScheme: colorScheme,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      cardTheme: CardThemeData(
        elevation: 0,
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cornerRadius),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(cornerRadius),
        ),
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cornerRadius + 4),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }
}
