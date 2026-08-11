import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/batch.dart';
import '../../domain/validators/product_validator.dart';
import '../utils/product_field_error_l10n.dart';

/// What the batch dialog resolved to.
///
/// A batch to save, or a request to delete the one being edited. Modelled as a
/// sealed type so the caller cannot forget the delete case.
sealed class BatchFormResult {
  const BatchFormResult();
}

/// The batch should be saved with these values.
class BatchSaved extends BatchFormResult {
  /// Creates a save result.
  const BatchSaved(this.batch);

  /// The batch as edited.
  final Batch batch;
}

/// The batch should be removed.
class BatchDeleted extends BatchFormResult {
  /// Creates a delete result.
  const BatchDeleted(this.batch);

  /// The batch to remove.
  final Batch batch;
}

/// Add or edit one batch: its buy price, quantity and input date.
///
/// A dialog rather than a page because a batch is three fields, and the list it
/// belongs to is the context that makes them meaningful.
class BatchFormDialog extends StatefulWidget {
  /// Creates the dialog.
  const BatchFormDialog({required this.batch, required this.isNew, super.key});

  /// The batch being edited, or a blank one seeded with today's date.
  final Batch batch;

  /// Whether this is a new batch, which hides the delete action.
  final bool isNew;

  /// Shows the dialog for [batch] and resolves to what the user chose.
  ///
  /// Resolves to `null` when dismissed.
  static Future<BatchFormResult?> show(
    BuildContext context, {
    required Batch batch,
    required bool isNew,
  }) {
    return showDialog<BatchFormResult>(
      context: context,
      builder: (context) => BatchFormDialog(batch: batch, isNew: isNew),
    );
  }

  @override
  State<BatchFormDialog> createState() => _BatchFormDialogState();
}

class _BatchFormDialogState extends State<BatchFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _buyPriceController;
  late final TextEditingController _quantityController;
  late DateTime _inputDate;

  @override
  void initState() {
    super.initState();
    _inputDate = widget.batch.inputDate;
    _buyPriceController = TextEditingController(
      text: widget.isNew ? '' : widget.batch.buyPrice.toStringAsFixed(0),
    );
    _quantityController = TextEditingController(
      text: widget.isNew ? '' : widget.batch.quantity.toString(),
    );
  }

  @override
  void dispose() {
    _buyPriceController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _inputDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(_inputDate.year + 5, 12, 31),
    );
    if (picked == null) return;
    setState(() => _inputDate = picked);
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final buyPrice = ProductValidator.parsePrice(_buyPriceController.text);
    final quantity = ProductValidator.parseQuantity(_quantityController.text);
    if (buyPrice == null || quantity == null) return;

    Navigator.of(context).pop(
      BatchSaved(
        widget.batch.copyWith(
          buyPrice: buyPrice,
          quantity: quantity,
          inputDate: _inputDate,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return AlertDialog(
      scrollable: true,
      title: Text(widget.isNew ? l10n.actionAddBatch : l10n.actionEditBatch),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _buyPriceController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              autofocus: widget.isNew,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: l10n.labelBuyPrice,
                suffixText: '₫',
              ),
              validator: (value) =>
                  ProductValidator.validateBuyPrice(value)?.message(l10n),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _quantityController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(labelText: l10n.labelQuantity),
              validator: (value) =>
                  ProductValidator.validateQuantity(value)?.message(l10n),
              onFieldSubmitted: (_) => _save(),
            ),
            const SizedBox(height: 16),
            InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(12),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: l10n.labelInputDate,
                  suffixIcon: const Icon(Icons.calendar_today_outlined),
                ),
                child: Text(
                  context.formatters.date(_inputDate),
                  style: theme.textTheme.bodyLarge,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        if (!widget.isNew)
          TextButton(
            onPressed: () =>
                Navigator.of(context).pop(BatchDeleted(widget.batch)),
            style: TextButton.styleFrom(
              foregroundColor: theme.colorScheme.error,
            ),
            child: Text(l10n.actionDelete),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.actionCancel),
        ),
        FilledButton(onPressed: _save, child: Text(l10n.actionSave)),
      ],
    );
  }
}
