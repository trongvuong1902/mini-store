import 'package:flutter/material.dart';

import '../../l10n/gen/app_localizations.dart';

/// A full-screen error message with an optional retry button.
///
/// Used when a screen has nothing to show because loading failed, including the
/// startup screen shown when the local database cannot be opened.
class AppErrorView extends StatelessWidget {
  /// Creates an error placeholder.
  const AppErrorView({
    required this.title,
    required this.message,
    this.onRetry,
    this.icon = Icons.error_outline,
    super.key,
  });

  /// Short heading naming the problem.
  final String title;

  /// Explanation of the problem and, where possible, how to fix it.
  final String message;

  /// Invoked when the user asks to try again; the button is hidden when `null`.
  final VoidCallback? onRetry;

  /// Icon shown above the heading.
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: theme.colorScheme.error),
            const SizedBox(height: 16),
            Text(
              title,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: Text(l10n.actionRetry),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
