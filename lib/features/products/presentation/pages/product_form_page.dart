import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injector.dart';
import '../../../../core/error/app_failure.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_error_view.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/batch.dart';
import '../../domain/validators/product_validator.dart';
import '../cubit/product_form_cubit.dart';
import '../cubit/product_form_state.dart';
import '../utils/product_field_error_l10n.dart';
import '../widgets/image_source_sheet.dart';
import '../widgets/product_image.dart';

/// Screen used both to add a new product and to edit an existing one.
///
/// Pass [productId] to edit, or [initialBarcode] to start a new product with a
/// scanned code already filled in.
class ProductFormPage extends StatelessWidget {
  /// Creates the form screen.
  const ProductFormPage({this.productId, this.initialBarcode, super.key});

  /// Identifier of the product to edit, or `null` when creating one.
  final int? productId;

  /// Barcode to prefill when creating a product.
  final String? initialBarcode;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProductFormCubit>(
      create: (_) =>
          getIt<ProductFormCubit>()
            ..load(productId: productId, initialBarcode: initialBarcode),
      child: const _ProductFormView(),
    );
  }
}

class _ProductFormView extends StatefulWidget {
  const _ProductFormView();

  @override
  State<_ProductFormView> createState() => _ProductFormViewState();
}

class _ProductFormViewState extends State<_ProductFormView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _buyPriceController = TextEditingController();
  final _quantityController = TextEditingController();

  /// Whether the controllers have been seeded from the loaded product.
  bool _isPrefilled = false;

  @override
  void dispose() {
    _nameController.dispose();
    _buyPriceController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  /// Copies the loaded product into the text fields, once.
  ///
  /// Waits for [ProductFormStatus.ready]: the first build happens while the
  /// product is still loading, and marking the form prefilled there would leave
  /// the fields empty for the rest of the session.
  void _prefill(ProductFormState state) {
    if (_isPrefilled || state.status != ProductFormStatus.ready) return;
    _isPrefilled = true;

    // Editing fills the product's name. Scanning a barcode that is already
    // stocked shows the name read-only instead, and recommends the buy price
    // from the last batch bought — leaving only the quantity to enter.
    final product = state.product ?? state.existing?.product;
    if (product == null) return;

    _nameController.text = product.name;

    final lastBought = state.recommendedFrom;
    if (lastBought != null) {
      _buyPriceController.text = lastBought.buyPrice.toStringAsFixed(0);
    }
  }

  Future<void> _pickInputDate(DateTime current) async {
    final cubit = context.read<ProductFormCubit>();

    final picked = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime(2000),
      lastDate: DateTime(current.year + 5, 12, 31),
    );
    if (picked == null) return;

    cubit.setInputDate(picked);
  }

  Future<void> _scanBarcode() async {
    final cubit = context.read<ProductFormCubit>();
    final scanned = await GoRouter.of(context).push<String>(AppRoutes.scanner);
    if (scanned == null || scanned.isEmpty) return;
    cubit.setBarcode(scanned);
  }

  Future<void> _changePhoto(ProductFormState state) async {
    final cubit = context.read<ProductFormCubit>();

    final choice = await ImageSourceSheet.show(
      context,
      canRemove: state.hasImage,
    );
    if (choice == null) return;

    final source = choice.source;
    if (source == null) {
      await cubit.removeImage();
      return;
    }
    await cubit.pickImage(source);
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    unawaited(
      context.read<ProductFormCubit>().submit(
        name: _nameController.text,
        buyPrice: _buyPriceController.text,
        quantity: _quantityController.text,
      ),
    );
  }

  void _handleStateChange(BuildContext context, ProductFormState state) {
    final l10n = AppLocalizations.of(context);

    if (state.savedProduct != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.snackProductSaved)));
      context.pop();
      return;
    }

    final failure = state.failure;
    if (failure == null) return;

    context.read<ProductFormCubit>().consumeFailure();

    if (failure.requiresDialog) {
      unawaited(_showFailureDialog(context, failure));
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(failure.describe(l10n))));
  }

  Future<void> _showFailureDialog(
    BuildContext context,
    AppFailure failure,
  ) async {
    final l10n = AppLocalizations.of(context);
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(failure.title(l10n) ?? l10n.errorGeneric),
        content: Text(failure.describe(l10n)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.actionOk),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocConsumer<ProductFormCubit, ProductFormState>(
      listenWhen: (previous, current) =>
          previous.savedProduct != current.savedProduct ||
          previous.failure != current.failure,
      listener: _handleStateChange,
      builder: (context, state) {
        _prefill(state);

        return Scaffold(
          appBar: AppBar(
            title: Text(
              state.isEditing ? l10n.actionEditProduct : l10n.actionAddProduct,
            ),
          ),
          body: switch (state.status) {
            ProductFormStatus.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            ProductFormStatus.notFound => AppErrorView(
              title: l10n.errorProductNotFound,
              message: l10n.emptyProductsMessage,
              icon: Icons.search_off,
            ),
            ProductFormStatus.ready => _buildForm(context, state),
          },
        );
      },
    );
  }

  Widget _buildForm(BuildContext context, ProductFormState state) {
    final l10n = AppLocalizations.of(context);

    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // A restock does not change what the thing is, so its identity
                // is shown rather than offered for editing. Creating and
                // editing both need it editable.
                if (state.isRestocking)
                  _RestockedIdentity(
                    fileName: state.imageFileName,
                    name: state.existing!.name,
                    barcode: state.barcode,
                  )
                else ...[
                  _PhotoPicker(
                    fileName: state.imageFileName,
                    isBusy: state.isPickingImage,
                    onPressed: () => unawaited(_changePhoto(state)),
                  ),
                  const SizedBox(height: 16),
                  _BarcodeField(
                    barcode: state.barcode,
                    onScan: () => unawaited(_scanBarcode()),
                    onClear: () =>
                        context.read<ProductFormCubit>().setBarcode(''),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _nameController,
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(labelText: l10n.labelName),
                    validator: (value) =>
                        ProductValidator.validateName(value)?.message(l10n),
                  ),
                ],
                if (state.hasExistingBatches) ...[
                  const SizedBox(height: 16),
                  _ExistingBatches(batches: state.existingBatches),
                ],
                // Buy price, quantity and input date describe a *batch*, so
                // they are asked for whenever one is being written — creating a
                // product or restocking it. Editing changes identity alone;
                // existing batches are edited on the detail screen.
                //
                // There is no sell price here on purpose. Scanning stock in
                // captures what is known at the time; what to charge is decided
                // later, on the detail screen, where the cost is known.
                if (!state.isEditing) ...[
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _buyPriceController,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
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
                    onFieldSubmitted: (_) => _submit(),
                  ),
                  const SizedBox(height: 16),
                  _InputDateField(
                    date: state.inputDate,
                    onPressed: () => unawaited(
                      _pickInputDate(state.inputDate ?? DateTime.now()),
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: state.isBusy ? null : _submit,
                  icon: state.isSaving
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save_outlined),
                  label: Text(l10n.actionSave),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Read-only list of the batches already stocked under the scanned barcode.
///
/// Newest first: this reads as a purchase history, and the top line is the one
/// whose prices the form has just recommended.
class _ExistingBatches extends StatelessWidget {
  const _ExistingBatches({required this.batches});

  final List<Batch> batches;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final formatters = context.formatters;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.formExistingBatches,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          for (final batch in batches)
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Text(
                l10n.batchSummary(
                  formatters.date(batch.inputDate),
                  formatters.currency(batch.buyPrice),
                  batch.quantity,
                ),
                style: theme.textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    );
  }
}

/// Tappable field showing the date this batch was taken into stock.
class _InputDateField extends StatelessWidget {
  const _InputDateField({required this.date, required this.onPressed});

  /// The chosen date, or `null` while the form is still loading.
  final DateTime? date;

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: l10n.labelInputDate,
          suffixIcon: const Icon(Icons.calendar_today_outlined),
        ),
        child: Text(
          date == null ? '' : context.formatters.date(date!),
          style: theme.textTheme.bodyLarge,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}

/// Product photo preview with the button that opens the source sheet.
class _PhotoPicker extends StatelessWidget {
  const _PhotoPicker({
    required this.fileName,
    required this.isBusy,
    required this.onPressed,
  });

  final String? fileName;
  final bool isBusy;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hasImage = fileName != null && fileName!.isNotEmpty;

    return Row(
      children: [
        ProductImage(fileName: fileName, size: 96),
        const SizedBox(width: 16),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: isBusy ? null : onPressed,
            icon: isBusy
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.photo_camera_outlined),
            label: Text(
              hasImage ? l10n.actionChangePhoto : l10n.actionAddPhoto,
            ),
          ),
        ),
      ],
    );
  }
}

/// The identity of the product being restocked, shown but not editable.
///
/// A restock adds stock to something that already exists, so its photo, name
/// and barcode are context rather than input. Offering them as fields would
/// invite a stray keystroke to rename a product everywhere it appears — and the
/// name is what the user is relying on to confirm they scanned the right thing.
/// Both stay editable through Edit product on the detail screen.
class _RestockedIdentity extends StatelessWidget {
  const _RestockedIdentity({
    required this.fileName,
    required this.name,
    required this.barcode,
  });

  final String? fileName;
  final String name;
  final String barcode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ProductImage(fileName: fileName, size: 96),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                name,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                barcode.isEmpty ? l10n.labelNoBarcode : barcode,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Read-only barcode display with scan and clear actions.
///
/// The barcode is never typed by hand: it either comes from the scanner or is
/// left empty, which keeps mistyped codes out of the inventory.
class _BarcodeField extends StatelessWidget {
  const _BarcodeField({
    required this.barcode,
    required this.onScan,
    required this.onClear,
  });

  final String barcode;
  final VoidCallback onScan;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final hasBarcode = barcode.isNotEmpty;

    return InputDecorator(
      decoration: InputDecoration(
        labelText: l10n.labelBarcode,
        suffixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (hasBarcode)
              IconButton(
                tooltip: l10n.searchClear,
                icon: const Icon(Icons.close),
                onPressed: onClear,
              ),
            IconButton(
              tooltip: l10n.actionScanBarcode,
              icon: const Icon(Icons.qr_code_scanner),
              onPressed: onScan,
            ),
          ],
        ),
      ),
      child: Text(
        hasBarcode ? barcode : l10n.labelNoBarcode,
        style: hasBarcode
            ? theme.textTheme.bodyLarge
            : theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
