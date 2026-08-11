import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/batch.dart';
import '../../domain/entities/stocked_product.dart';
import '../../domain/validators/product_validator.dart';
import 'product_image.dart';

/// What the sell dialog resolved to: which batch, how many units, at what
/// unit price.
typedef SellRequest = ({Batch batch, int quantity, double unitPrice});

/// Confirmation dialog asking how many units of a product to sell, and at what
/// price.
///
/// The quantity can be nudged with the − / + buttons or typed straight into the
/// field, which matters once you are selling more than a couple of units. The
/// price starts at the product's list price and can be overridden for this sale
/// — a discount, a sale at cost, or a giveaway. The product is never repriced:
/// the override travels with the recorded sale only.
///
/// The dialog owns nothing but the two numbers. Whether the quantity is
/// sellable is [Product.canSell], the price is read with
/// [ProductValidator.parsePrice], and the sale itself is performed by the cubit
/// after this dialog resolves.
class SellProductDialog extends StatefulWidget {
  /// Creates the sell dialog.
  const SellProductDialog({required this.item, super.key});

  /// The item being sold, with all of its batches.
  final StockedProduct item;

  /// Shows the dialog and resolves to the chosen batch, quantity and price.
  ///
  /// Resolves to `null` when the user cancels or dismisses it, so callers can
  /// treat "no answer" and "sell nothing" identically.
  static Future<SellRequest?> show(
    BuildContext context, {
    required StockedProduct item,
  }) {
    return showDialog<SellRequest>(
      context: context,
      builder: (context) => SellProductDialog(item: item),
    );
  }

  @override
  State<SellProductDialog> createState() => _SellProductDialogState();
}

class _SellProductDialogState extends State<SellProductDialog> {
  late final TextEditingController _quantityController;
  late final TextEditingController _priceController;

  /// The batch the sale draws from. Starts at the one that sells next.
  late Batch _batch;

  /// The quantity currently entered, or `null` when the field cannot be read
  /// as a number.
  int? _quantity = kDefaultSellQuantity;

  /// The unit price currently entered, or `null` when the field is empty.
  late double? _unitPrice;

  @override
  void initState() {
    super.initState();
    _batch = widget.item.nextToSell!;
    _quantityController = TextEditingController(text: '$kDefaultSellQuantity');
    _unitPrice = widget.item.sellPrice;
    _priceController = TextEditingController(text: _priceText());
  }

  /// The price to seed the field with: the product's, or nothing.
  ///
  /// Empty for an unpriced product, which leaves `_isValid` false and the Sell
  /// action inert. Callers already refuse to open the dialog in that case, so
  /// this only ever runs as a backstop — but seeding `"0"` there would offer a
  /// one-tap giveaway, which is the one outcome worth being defensive about.
  String _priceText() {
    final price = widget.item.sellPrice;
    return price == null ? '' : price.toStringAsFixed(0);
  }

  /// Switches the sale to [batch], re-seeding the price and the quantity.
  ///
  /// The quantity has to move because each batch has its own stock and would
  /// otherwise offer more than it can cover. The price resets to the product's
  /// asking price, discarding a typed discount along with the batch it was
  /// meant for.
  void _selectBatch(Batch batch) {
    if (batch.id == _batch.id) return;
    setState(() {
      _batch = batch;
      _priceController.text = _priceText();
      _quantity = kDefaultSellQuantity;
      _quantityController.text = '$kDefaultSellQuantity';
    });
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  /// Whether the entered numbers describe a sale that can go ahead.
  ///
  /// There is deliberately no lower bound on the price: `0` is a giveaway and
  /// anything under the buy price is a loss the user is entitled to take. Only
  /// an empty price field blocks the sale.
  bool get _isValid =>
      _quantity != null && _batch.canSell(_quantity!) && _unitPrice != null;

  void _onQuantityChanged(String raw) {
    setState(() => _quantity = int.tryParse(raw.trim()));
  }

  void _onPriceChanged(String raw) {
    setState(() => _unitPrice = ProductValidator.parsePrice(raw));
  }

  /// Moves the quantity by [delta], clamped to what is in stock.
  ///
  /// Writing the result back into the controller keeps the field and the
  /// stepper buttons showing the same number.
  void _step(int delta) {
    final next = ((_quantity ?? 0) + delta).clamp(1, _batch.quantity);
    setState(() {
      _quantity = next;
      _quantityController.text = '$next';
      _quantityController.selection = TextSelection.collapsed(
        offset: _quantityController.text.length,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final formatters = context.formatters;
    final item = widget.item;

    // Both figures collapse to zero while the form is incomplete, so the
    // summary never shows a total derived from half-entered numbers.
    final quantity = _isValid ? _quantity! : 0;
    final unitPrice = _unitPrice ?? 0;
    final profit = (unitPrice - _batch.buyPrice) * quantity;

    return AlertDialog(
      // Three controls plus two summary rows do not fit a short screen at a
      // large text scale, and AlertDialog does not scroll its content by
      // default — it overflows.
      scrollable: true,
      title: Text(
        l10n.dialogSellTitle(item.name),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Only worth asking when there is a choice to make.
          if (item.hasMultipleBatches) ...[
            _BatchPicker(
              item: item,
              selected: _batch,
              onSelected: _selectBatch,
            ),
            const Divider(height: 32),
          ],
          // The product row no longer carries the barcode or the buy price, so
          // this is where they are shown - on the one screen opened for a
          // single product on purpose.
          _ProductDetail(item: item, batch: _batch),
          const Divider(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton.filledTonal(
                tooltip: l10n.actionDecreaseQuantity,
                onPressed: (_quantity ?? 0) > 1 ? () => _step(-1) : null,
                icon: const Icon(Icons.remove),
              ),
              SizedBox(
                width: 96,
                child: TextField(
                  controller: _quantityController,
                  onChanged: _onQuantityChanged,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: theme.textTheme.headlineSmall,
                  decoration: const InputDecoration(isDense: true),
                ),
              ),
              IconButton.filledTonal(
                tooltip: l10n.actionIncreaseQuantity,
                onPressed: (_quantity ?? 0) < _batch.quantity
                    ? () => _step(1)
                    : null,
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _priceController,
            onChanged: _onPriceChanged,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.end,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: l10n.dialogSellUnitPrice,
              suffixText: '₫',
              isDense: true,
            ),
          ),
          const SizedBox(height: 20),
          _SummaryRow(
            label: l10n.dialogSellTotal,
            value: formatters.currency(unitPrice * quantity),
            emphasized: true,
          ),
          const SizedBox(height: 4),
          _SummaryRow(
            label: l10n.labelProfit,
            value: formatters.signedCurrency(profit),
            // Selling below cost is allowed, so the loss has to be visible.
            // Matches how SaleTile renders a negative profit in the history.
            valueColor: profit < 0 ? theme.colorScheme.error : null,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.actionCancel),
        ),
        FilledButton(
          onPressed: _isValid
              ? () => Navigator.of(context).pop((
                  batch: _batch,
                  quantity: _quantity!,
                  unitPrice: _unitPrice!,
                ))
              : null,
          child: Text(l10n.actionSell),
        ),
      ],
    );
  }
}

/// Radio list of the batches a sale can draw from, oldest first.
///
/// Oldest first is the order stock should leave in, so the list reads as a
/// queue and the default sits at the top. Depleted batches are shown but not
/// selectable — hiding them would make stock appear to vanish.
class _BatchPicker extends StatelessWidget {
  const _BatchPicker({
    required this.item,
    required this.selected,
    required this.onSelected,
  });

  final StockedProduct item;
  final Batch selected;
  final ValueChanged<Batch> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final formatters = context.formatters;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.dialogSellChooseBatch,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 4),
        RadioGroup<int>(
          groupValue: selected.id,
          onChanged: (id) {
            if (id == null) return;
            onSelected(item.batches.firstWhere((batch) => batch.id == id));
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final batch in item.batches)
                RadioListTile<int>(
                  value: batch.id,
                  // Depleted batches stay visible but cannot be chosen.
                  enabled: !batch.isOutOfStock,
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    l10n.batchSummary(
                      formatters.date(batch.inputDate),
                      formatters.currency(batch.buyPrice),
                      batch.quantity,
                    ),
                    style: theme.textTheme.bodyMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Photo, barcode, prices and stock for the product being sold.
///
/// This is the detail the product row deliberately leaves out. It is read-only
/// — the editable price lives in the field below it.
class _ProductDetail extends StatelessWidget {
  const _ProductDetail({required this.item, required this.batch});

  /// Identity and asking price.
  final StockedProduct item;

  /// The batch the sale draws from, which is where the cost comes from.
  final Batch batch;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final formatters = context.formatters;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProductImage(fileName: item.imageFileName, size: 72),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.qr_code_2,
                    size: 14,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      item.product.hasBarcode
                          ? item.barcode
                          : l10n.labelNoBarcode,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _SummaryRow(
                label: l10n.labelBuyPrice,
                value: formatters.currency(batch.buyPrice),
              ),
              const SizedBox(height: 2),
              _SummaryRow(
                label: l10n.dialogSellListPrice,
                value: item.isPriced
                    ? formatters.currency(item.sellPrice!)
                    : l10n.labelNotPriced,
              ),
              const SizedBox(height: 2),
              _SummaryRow(
                label: l10n.labelInStock,
                value: formatters.integer(batch.quantity),
              ),
              const SizedBox(height: 2),
              _SummaryRow(
                label: l10n.labelInputDate,
                value: formatters.date(batch.inputDate),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// A label on the left and a figure on the right.
class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.emphasized = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool emphasized;

  /// Overrides the figure's colour; used to flag a loss.
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Both sides flex: at a large text scale the label and the figure do not
    // fit a phone-width dialog side by side, and a plain Row would overflow.
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            style: emphasized
                ? theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: valueColor ?? theme.colorScheme.primary,
                  )
                : theme.textTheme.bodyMedium?.copyWith(color: valueColor),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
