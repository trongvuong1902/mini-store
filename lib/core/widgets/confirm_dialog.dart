import 'package:flutter/material.dart';

import '../../l10n/gen/app_localizations.dart';

/// A two-button confirmation dialog.
///
/// Used before destructive actions such as deleting a product.
class ConfirmDialog extends StatelessWidget {
  /// Creates a confirmation dialog.
  const ConfirmDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
    this.isDestructive = true,
    super.key,
  });

  /// Heading describing the action awaiting confirmation.
  final String title;

  /// Explanation of what happens if the user confirms.
  final String message;

  /// Label of the confirming button.
  final String confirmLabel;

  /// Whether the confirming button is styled as destructive.
  final bool isDestructive;

  /// Shows the dialog and resolves to `true` only when the user confirms.
  ///
  /// Dismissing the dialog by tapping outside resolves to `false`, so callers
  /// never have to deal with a `null` result.
  static Future<bool> show(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
    bool isDestructive = true,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => ConfirmDialog(
        title: title,
        message: message,
        confirmLabel: confirmLabel,
        isDestructive: isDestructive,
      ),
    );
    return confirmed ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.actionCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: isDestructive
              ? FilledButton.styleFrom(
                  backgroundColor: colorScheme.error,
                  foregroundColor: colorScheme.onError,
                )
              : null,
          child: Text(confirmLabel),
        ),
      ],
    );
  }
}
