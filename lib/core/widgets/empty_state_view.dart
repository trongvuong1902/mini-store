import 'package:flutter/material.dart';

/// A centred icon, heading and explanation shown in place of an empty list.
class EmptyStateView extends StatelessWidget {
  /// Creates an empty-state placeholder.
  const EmptyStateView({
    required this.icon,
    required this.title,
    required this.message,
    this.action,
    super.key,
  });

  /// Illustrative icon shown above the heading.
  final IconData icon;

  /// Short heading naming the empty state.
  final String title;

  /// Explanation telling the user how to fill this screen.
  final String message;

  /// Optional call-to-action button.
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: theme.colorScheme.onSurfaceVariant),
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
            if (action != null) ...[const SizedBox(height: 24), action!],
          ],
        ),
      ),
    );
  }
}
