import 'package:flutter/material.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../../products/presentation/widgets/product_image.dart';
import '../../domain/entities/sale.dart';

/// A single entry in the sale history.
///
/// Shows the product as it was at the time of the sale, the quantity and unit
/// price, the margin earned, and when it happened.
class SaleTile extends StatelessWidget {
  /// Creates a sale history entry.
  const SaleTile({required this.sale, required this.onUndo, super.key});

  /// The recorded sale to display.
  final Sale sale;

  /// Called when the user asks to reverse this sale.
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final formatters = context.formatters;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductImage(fileName: sale.imageFileName, size: 48),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    sale.productName,
                    style: theme.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.saleQuantityAndUnitPrice(
                      sale.quantity,
                      formatters.currency(sale.sellPrice),
                    ),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    formatters.dateTime(sale.soldAt),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // Flexible, not fixed: the undo button costs 48px of the row, and
            // the Vietnamese profit label at a large text scale would otherwise
            // push this column past the edge.
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    formatters.currency(sale.total),
                    style: theme.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${l10n.labelProfit} '
                    '${formatters.signedCurrency(sale.profit)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: sale.profit >= 0
                          ? colorScheme.primary
                          : colorScheme.error,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: l10n.actionUndo,
              onPressed: onUndo,
              icon: const Icon(Icons.undo),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
      ),
    );
  }
}
