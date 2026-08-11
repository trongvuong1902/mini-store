import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/stocked_product.dart';
import '../../domain/pricing.dart';
import '../../domain/validators/product_validator.dart';
import '../utils/product_field_error_l10n.dart';

/// The price the dialog resolved to.
///
/// Both halves are returned because the entered markup is stored rather than
/// re-derived: rounding the price to whole đồng means a percentage computed
/// back from it can drift from the one that was typed.
typedef PriceRequest = ({double sellPrice, double? markupPercent});

/// Sets a product's sell price, by amount or by markup over its cost.
///
/// The two fields are bound in both directions: type a percentage and the price
/// follows, type a price and the percentage follows. This is where that binding
/// belongs — it needs a cost to work against, and the cost of the stock on hand
/// is known here and nowhere on the product form.
class SetPriceDialog extends StatefulWidget {
  /// Creates the dialog.
  const SetPriceDialog({required this.item, super.key});

  /// The product being priced, with the batches its cost is averaged over.
  final StockedProduct item;

  /// Shows the dialog for [item] and resolves to the chosen price.
  ///
  /// Resolves to `null` when dismissed.
  static Future<PriceRequest?> show(
    BuildContext context, {
    required StockedProduct item,
  }) {
    return showDialog<PriceRequest>(
      context: context,
      builder: (context) => SetPriceDialog(item: item),
    );
  }

  @override
  State<SetPriceDialog> createState() => _SetPriceDialogState();
}

class _SetPriceDialogState extends State<SetPriceDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _sellPriceController;
  late final TextEditingController _markupController;

  /// Guards the markup/price recalculation from re-entering itself.
  ///
  /// Writing into a controller fires its `onChanged`, so without this the two
  /// handlers would keep recalculating each other.
  bool _isSyncing = false;

  /// The cost the markup is measured against.
  double get _basis => widget.item.pricingBasis;

  @override
  void initState() {
    super.initState();
    final price = widget.item.sellPrice;
    _sellPriceController = TextEditingController(
      text: price == null ? '' : price.toStringAsFixed(0),
    );

    final markup = widget.item.markupPercent;
    _markupController = TextEditingController(
      text: markup == null ? '' : Pricing.format(markup),
    );
  }

  @override
  void dispose() {
    _sellPriceController.dispose();
    _markupController.dispose();
    super.dispose();
  }

  /// Recalculates the price after the markup was typed.
  void _syncPriceFromMarkup() {
    if (_isSyncing) return;

    final markup = ProductValidator.parsePercent(_markupController.text);
    if (markup == null || _basis <= 0) return;

    _isSyncing = true;
    _sellPriceController.text = Pricing.sellPriceFrom(
      buyPrice: _basis,
      markupPercent: markup,
    ).toStringAsFixed(0);
    _isSyncing = false;

    _formKey.currentState?.validate();
  }

  /// Recalculates the markup after the price was typed directly.
  void _syncMarkupFromPrice() {
    if (_isSyncing) return;

    final sellPrice = ProductValidator.parsePrice(_sellPriceController.text);
    if (sellPrice == null) return;

    final markup = Pricing.markupFrom(buyPrice: _basis, sellPrice: sellPrice);
    if (markup == null) return;

    _isSyncing = true;
    _markupController.text = Pricing.format(markup);
    _isSyncing = false;
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final sellPrice = ProductValidator.parsePrice(_sellPriceController.text);
    if (sellPrice == null) return;

    Navigator.of(context).pop((
      sellPrice: sellPrice,
      markupPercent: ProductValidator.parsePercent(_markupController.text),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final formatters = context.formatters;

    return AlertDialog(
      // Without this the content overflows at large text scales.
      scrollable: true,
      title: Text(l10n.dialogSetPriceTitle),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // The cost being marked up, so the percentage below means
            // something concrete rather than being a number in the abstract.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    l10n.labelAverageCost,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    formatters.currency(_basis),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _markupController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: l10n.labelMarkupPercent,
                suffixText: '%',
              ),
              onChanged: (_) => _syncPriceFromMarkup(),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _sellPriceController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              autofocus: true,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: l10n.labelSellPrice,
                suffixText: '₫',
              ),
              validator: (value) => ProductValidator.validateSellPrice(
                value,
                buyPrice: _basis,
              )?.message(l10n),
              onChanged: (_) => _syncMarkupFromPrice(),
              onFieldSubmitted: (_) => _save(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.actionCancel),
        ),
        FilledButton(onPressed: _save, child: Text(l10n.actionSave)),
      ],
    );
  }
}
