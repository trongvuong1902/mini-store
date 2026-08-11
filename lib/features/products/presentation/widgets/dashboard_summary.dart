import 'package:flutter/material.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/inventory_summary.dart';

/// The dashboard shown at the top of the home screen.
///
/// Presents the four figures describing the whole inventory. The tiles reflow
/// into two or four columns depending on the available width, so the dashboard
/// stays readable from a narrow phone to a tablet.
class DashboardSummary extends StatelessWidget {
  /// Creates the dashboard.
  const DashboardSummary({required this.summary, super.key});

  /// Aggregated inventory figures to display.
  final InventorySummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final formatters = context.formatters;

    final tiles = <_StatTileData>[
      _StatTileData(
        label: l10n.dashboardTotalProducts,
        value: formatters.integer(summary.totalProducts),
        icon: Icons.inventory_2_outlined,
      ),
      _StatTileData(
        label: l10n.dashboardInventoryValue,
        value: formatters.currency(summary.inventoryValue),
        icon: Icons.account_balance_wallet_outlined,
      ),
      _StatTileData(
        label: l10n.dashboardPotentialRevenue,
        value: formatters.currency(summary.potentialRevenue),
        icon: Icons.trending_up,
      ),
      _StatTileData(
        label: l10n.dashboardPotentialProfit,
        value: formatters.currency(summary.potentialProfit),
        icon: Icons.savings_outlined,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 8.0;
        final columns = constraints.maxWidth >= 720 ? 4 : 2;
        final tileWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                for (final tile in tiles)
                  SizedBox(
                    width: tileWidth,
                    child: _StatTile(data: tile),
                  ),
              ],
            ),
            // Revenue and profit above describe the priced stock only. Saying
            // how much is left out is what stops those two being read as the
            // whole picture.
            if (summary.hasUnpriced) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.sell_outlined,
                    size: 16,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      l10n.dashboardUnpriced(summary.unpricedCount),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Content of a single dashboard tile.
class _StatTileData {
  const _StatTileData({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;
}

/// A single labelled figure in the dashboard.
class _StatTile extends StatelessWidget {
  const _StatTile({required this.data});

  final _StatTileData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      color: colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(data.icon, size: 16, color: colorScheme.primary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    data.label,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              data.value,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
