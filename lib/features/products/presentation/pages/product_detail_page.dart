import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injector.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_error_view.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../../sales/domain/usecases/sell_product.dart';
import '../../domain/entities/batch.dart';
import '../../domain/entities/stocked_product.dart';
import '../../domain/repositories/product_repository.dart';
import '../cubit/product_detail_cubit.dart';
import '../cubit/product_detail_state.dart';
import '../widgets/batch_form_dialog.dart';
import '../widgets/product_image.dart';
import '../widgets/sell_product_dialog.dart';
import '../widgets/set_price_dialog.dart';

/// Everything known about one product: its identity, what its stock cost, and
/// the batches it is made of.
///
/// This is where a scanned barcode lands and where batches are edited — the
/// two things the home row deliberately leaves out.
class ProductDetailPage extends StatelessWidget {
  /// Creates the detail screen for [productId].
  const ProductDetailPage({required this.productId, super.key});

  /// Identifier of the product to show.
  final int productId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProductDetailCubit>(
      create: (_) => ProductDetailCubit(
        getIt<ProductRepository>(),
        getIt<SellProductUseCase>(),
        productId,
      ),
      child: const _ProductDetailView(),
    );
  }
}

class _ProductDetailView extends StatelessWidget {
  const _ProductDetailView();

  Future<void> _editBatch(
    BuildContext context,
    StockedProduct item,
    Batch batch, {
    required bool isNew,
  }) async {
    final cubit = context.read<ProductDetailCubit>();

    final result = await BatchFormDialog.show(
      context,
      batch: batch,
      isNew: isNew,
    );

    switch (result) {
      case null:
        return;
      case BatchSaved(:final batch):
        await cubit.saveBatch(batch);
      case BatchDeleted(:final batch):
        if (!context.mounted) return;
        await _confirmDeleteBatch(context, batch);
    }
  }

  Future<void> _confirmDeleteBatch(BuildContext context, Batch batch) async {
    final cubit = context.read<ProductDetailCubit>();
    final l10n = AppLocalizations.of(context);
    final formatters = context.formatters;

    final confirmed = await ConfirmDialog.show(
      context,
      title: l10n.dialogDeleteBatchTitle,
      message: l10n.dialogDeleteBatchMessage(
        batch.quantity,
        formatters.date(batch.inputDate),
      ),
      confirmLabel: l10n.actionDelete,
    );

    if (confirmed) await cubit.deleteBatch(batch);
  }

  Future<void> _confirmSell(BuildContext context, StockedProduct item) async {
    final cubit = context.read<ProductDetailCubit>();

    final request = await SellProductDialog.show(context, item: item);
    if (request == null) return;

    await cubit.sell(
      request.batch,
      quantity: request.quantity,
      unitPrice: request.unitPrice,
    );
  }

  /// Opens the pricing dialog and stores what it resolves to.
  Future<void> _setPrice(BuildContext context, StockedProduct item) async {
    final cubit = context.read<ProductDetailCubit>();
    final request = await SetPriceDialog.show(context, item: item);
    if (request == null) return;

    await cubit.setPrice(
      sellPrice: request.sellPrice,
      markupPercent: request.markupPercent,
    );
  }

  void _handleNotifications(BuildContext context, ProductDetailState state) {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);

    final failure = state.actionFailure;
    if (failure != null) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(failure.describe(l10n))));
    }

    final sale = state.lastSale;
    if (sale != null) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              l10n.snackSaleRecorded(sale.quantity, sale.productName),
            ),
          ),
        );
    }

    context.read<ProductDetailCubit>().consumeNotifications();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocConsumer<ProductDetailCubit, ProductDetailState>(
      listenWhen: (previous, current) =>
          current.hasNotification &&
          (previous.actionFailure != current.actionFailure ||
              previous.lastSale != current.lastSale),
      listener: _handleNotifications,
      builder: (context, state) {
        final item = state.item;

        return Scaffold(
          appBar: AppBar(
            title: Text(item?.name ?? l10n.productsTitle),
            actions: [
              if (item != null)
                IconButton(
                  tooltip: l10n.actionEditProduct,
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () =>
                      context.push(AppRoutes.editProduct(item.product.id)),
                ),
            ],
          ),
          body: switch (state.status) {
            ProductDetailStatus.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            ProductDetailStatus.notFound => AppErrorView(
              title: l10n.errorProductNotFound,
              message: l10n.emptyProductsMessage,
              icon: Icons.search_off,
            ),
            ProductDetailStatus.failure => AppErrorView(
              title: l10n.errorDatabaseTitle,
              message: state.failure?.describe(l10n) ?? l10n.errorGeneric,
            ),
            ProductDetailStatus.ready => _DetailBody(
              item: item!,
              onEditBatch: (batch) =>
                  unawaited(_editBatch(context, item, batch, isNew: false)),
              onAddBatch: () => unawaited(
                _editBatch(
                  context,
                  item,
                  Batch(
                    productId: item.product.id,
                    buyPrice: 0,
                    quantity: 0,
                    inputDate: DateTime.now(),
                    createdAt: DateTime.now(),
                    updatedAt: DateTime.now(),
                  ),
                  isNew: true,
                ),
              ),
              onSell: () => unawaited(_confirmSell(context, item)),
              onSetPrice: () => unawaited(_setPrice(context, item)),
            ),
          },
        );
      },
    );
  }
}

/// Summary header, batch list and actions for a loaded product.
class _DetailBody extends StatelessWidget {
  const _DetailBody({
    required this.item,
    required this.onEditBatch,
    required this.onAddBatch,
    required this.onSell,
    required this.onSetPrice,
  });

  final StockedProduct item;
  final ValueChanged<Batch> onEditBatch;
  final VoidCallback onAddBatch;
  final VoidCallback onSell;
  final VoidCallback onSetPrice;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final formatters = context.formatters;

    // Newest first: the batch list reads as a purchase history, even though
    // stock leaves oldest first.
    final batches = item.batches.reversed.toList(growable: false);
    final markup = item.markupPercent;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductImage(fileName: item.imageFileName, size: 88),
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
                    label: l10n.labelAverageCost,
                    value: formatters.currency(item.averageBuyPrice),
                  ),
                  const SizedBox(height: 2),
                  _SummaryRow(
                    label: l10n.labelSellPrice,
                    value: item.isPriced
                        ? formatters.currency(item.sellPrice!)
                        : l10n.labelNotPriced,
                    emphasized: true,
                  ),
                  if (markup != null) ...[
                    const SizedBox(height: 2),
                    _SummaryRow(
                      label: l10n.labelMarkupPercent,
                      value: '${markup.toStringAsFixed(0)} %',
                    ),
                  ],
                  const SizedBox(height: 2),
                  _SummaryRow(
                    label: l10n.labelInStock,
                    value: formatters.integer(item.totalQuantity),
                  ),
                  const SizedBox(height: 8),
                  // Filled while the product is unpriced, because until it is
                  // priced this is the only thing that can usefully be done
                  // here — selling is disabled below.
                  Align(
                    alignment: Alignment.centerLeft,
                    child: item.isPriced
                        ? TextButton.icon(
                            onPressed: onSetPrice,
                            icon: const Icon(Icons.sell_outlined, size: 18),
                            label: Text(l10n.actionSetPrice),
                          )
                        : FilledButton.tonalIcon(
                            onPressed: onSetPrice,
                            icon: const Icon(Icons.sell_outlined, size: 18),
                            label: Text(l10n.actionSetPrice),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const Divider(height: 32),
        Text(
          l10n.sectionBatches,
          style: theme.textTheme.titleSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        for (final batch in batches)
          Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              onTap: () => onEditBatch(batch),
              title: Text(
                l10n.batchSummary(
                  formatters.date(batch.inputDate),
                  formatters.currency(batch.buyPrice),
                  batch.quantity,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.edit_outlined, size: 20),
            ),
          ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: onAddBatch,
          icon: const Icon(Icons.add),
          label: Text(l10n.actionAddBatch),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: (item.isOutOfStock || !item.isPriced) ? null : onSell,
          icon: const Icon(Icons.point_of_sale),
          label: Text(l10n.actionSell),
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
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Both sides flex: at a large text scale the label and the figure do not
    // fit a phone-width row side by side, and a plain Row would overflow.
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
                    color: theme.colorScheme.primary,
                  )
                : theme.textTheme.bodyMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
