import 'package:flutter/material.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/stocked_product.dart';
import 'product_image.dart';

/// A single product in the home screen list.
///
/// Shows the photo, name, barcode, both prices and the stock level, flags low
/// and depleted stock, and offers the sell action. The card renders state and
/// raises intents — the decisions behind [onSell] and [onTap] belong to
/// `ProductListCubit`.
class ProductCard extends StatelessWidget {
  /// Creates a product card.
  const ProductCard({
    required this.item,
    required this.onTap,
    required this.onSell,
    super.key,
  });

  /// The item to display, with every batch of it folded together.
  final StockedProduct item;

  /// Called when the card is tapped, to edit the product.
  final VoidCallback onTap;

  /// Called when the sell button is pressed.
  ///
  /// The button is disabled when the product is out of stock, so this is never
  /// invoked without stock available.
  final VoidCallback onSell;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final formatters = context.formatters;

    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductImage(fileName: item.imageFileName),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.name,
                      style: theme.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    // Only the selling price, so the row cannot disagree with
                    // the dialog. The barcode and buy price live there too.
                    // An unpriced product says so rather than showing 0 ₫,
                    // which would read as "free" rather than "undecided".
                    Text(
                      item.isPriced
                          ? formatters.currency(item.sellPrice!)
                          : l10n.labelNotPriced,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: item.isPriced
                            ? colorScheme.primary
                            : colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _Badge(
                          text:
                              '${l10n.labelQuantityShort} '
                              '${formatters.integer(item.totalQuantity)}',
                          background: colorScheme.surfaceContainerHighest,
                          foreground: colorScheme.onSurfaceVariant,
                        ),
                        if (item.hasMultipleBatches)
                          _Badge(
                            text: l10n.badgeBatchCount(item.batches.length),
                            background: colorScheme.secondaryContainer,
                            foreground: colorScheme.onSecondaryContainer,
                          ),
                        if (item.isOutOfStock)
                          _Badge(
                            text: l10n.badgeOutOfStock,
                            background: colorScheme.errorContainer,
                            foreground: colorScheme.onErrorContainer,
                          )
                        else if (item.isLowStock)
                          _Badge(
                            text: l10n.badgeLowStock,
                            background: colorScheme.tertiaryContainer,
                            foreground: colorScheme.onTertiaryContainer,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              FilledButton.tonalIcon(
                onPressed: (item.isOutOfStock || !item.isPriced)
                    ? null
                    : onSell,
                icon: const Icon(Icons.point_of_sale, size: 18),
                label: Text(l10n.actionSell),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A small rounded chip used for the quantity and stock badges.
class _Badge extends StatelessWidget {
  const _Badge({
    required this.text,
    required this.background,
    required this.foreground,
  });

  final String text;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: Theme.of(
          context,
        ).textTheme.labelSmall?.copyWith(color: foreground),
      ),
    );
  }
}
