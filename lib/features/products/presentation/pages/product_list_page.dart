import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/app_flavor.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/error/app_failure.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/widgets/app_error_view.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/stocked_product.dart';
import '../cubit/product_list_cubit.dart';
import '../cubit/product_list_state.dart';
import '../widgets/dashboard_summary.dart';
import '../widgets/product_card.dart';
import '../widgets/product_search_field.dart';
import '../widgets/sell_product_dialog.dart';

/// Home screen: inventory dashboard, search and the product list.
class ProductListPage extends StatelessWidget {
  /// Creates the home screen.
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProductListCubit>(
      create: (_) => getIt<ProductListCubit>(),
      child: const _ProductListView(),
    );
  }
}

class _ProductListView extends StatelessWidget {
  const _ProductListView();

  /// Starts the add-product flow by opening the scanner.
  ///
  /// The scanner returns `null` when the user backs out, an empty string when
  /// they choose to skip scanning, and a code otherwise.
  Future<void> _startAddFlow(BuildContext context) async {
    final router = GoRouter.of(context);

    final scanned = await router.push<String>(AppRoutes.scannerPath());
    if (scanned == null) return;

    // A barcode that is already stocked is not a duplicate any more — it is a
    // restock. The form looks it up and pre-fills what it can.
    await router.push<void>(AppRoutes.createWithBarcode(scanned));
  }

  /// Scans a barcode and applies it as the search filter.
  ///
  /// This is the bottom-centre button: it finds a product rather than adding
  /// one, which is what the counter workflow actually needs — scan the can the
  /// coworker is holding, then hit Sell on the card that remains.
  Future<void> _startScanSearch(BuildContext context) async {
    final cubit = context.read<ProductListCubit>();
    final router = GoRouter.of(context);

    final scanned = await router.push<String>(
      AppRoutes.scannerPath(allowManualEntry: false),
    );

    // Backing out of the scanner leaves any existing filter alone.
    if (scanned == null || scanned.isEmpty) return;

    final found = await cubit.findByBarcode(scanned);
    if (found != null) {
      await router.push<void>(AppRoutes.product(found.product.id));
      return;
    }

    // Nothing stocked under that code: narrow the list so the empty state can
    // offer to create it.
    cubit.searchByBarcode(scanned);
  }

  /// Asks which batch to sell, how many and at what price, then records it.
  Future<void> _confirmSell(BuildContext context, StockedProduct item) async {
    final cubit = context.read<ProductListCubit>();

    final request = await SellProductDialog.show(context, item: item);
    if (request == null) return;

    await cubit.sell(
      item,
      request.batch,
      quantity: request.quantity,
      unitPrice: request.unitPrice,
    );
  }

  /// Confirms removing an item, which means every batch of it.
  Future<void> _confirmDelete(BuildContext context, StockedProduct item) async {
    final cubit = context.read<ProductListCubit>();
    final l10n = AppLocalizations.of(context);

    final confirmed = await ConfirmDialog.show(
      context,
      title: l10n.dialogDeleteTitle,
      message: item.hasMultipleBatches
          ? '${l10n.dialogDeleteMessage(item.name)}\n'
                '${l10n.badgeBatchCount(item.batches.length)}'
          : l10n.dialogDeleteMessage(item.name),
      confirmLabel: l10n.actionDelete,
    );

    if (confirmed) {
      await cubit.deleteProduct(item);
    }
  }

  void _handleNotifications(BuildContext context, ProductListState state) {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final cubit = context.read<ProductListCubit>();

    final failure = state.actionFailure;
    if (failure != null) {
      if (failure.requiresDialog) {
        unawaited(_showFailureDialog(context, failure));
      } else {
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(failure.describe(l10n))));
      }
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
            // `sale` is captured here, so the action still works after
            // consumeNotifications() below clears it from the state.
            action: SnackBarAction(
              label: l10n.actionUndo,
              onPressed: () => unawaited(cubit.undoSale(sale)),
            ),
          ),
        );
    }

    final undone = state.lastUndoneSale;
    if (undone != null) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(l10n.snackSaleUndone(undone.productName))),
        );
    }

    final deleted = state.lastDeleted;
    if (deleted != null) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(l10n.snackProductDeleted(deleted.name))),
        );
    }

    cubit.consumeNotifications();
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

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        // Only development builds carry a marker; production renders nothing,
        // so a screenshot from either is unambiguous.
        actions: const [_FlavorChip(), SizedBox(width: 8)],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => unawaited(_startScanSearch(context)),
        tooltip: l10n.actionScanBarcode,
        child: const Icon(Icons.qr_code_scanner),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _HomeActionBar(
        onAdd: () => unawaited(_startAddFlow(context)),
        onViewHistory: () => context.push(AppRoutes.saleHistory),
      ),
      body: BlocConsumer<ProductListCubit, ProductListState>(
        // Compare the notification fields themselves rather than only checking
        // that one is set: the inventory stream emits again right after a sale
        // or deletion, carrying the same pending notification forward, and that
        // second emission must not show the snack bar a second time.
        listenWhen: (previous, current) =>
            current.hasNotification &&
            (previous.lastSale != current.lastSale ||
                previous.lastDeleted != current.lastDeleted ||
                previous.lastUndoneSale != current.lastUndoneSale ||
                previous.actionFailure != current.actionFailure),
        listener: _handleNotifications,
        builder: (context, state) {
          switch (state.status) {
            case ProductListStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case ProductListStatus.failure:
              return AppErrorView(
                title: l10n.errorDatabaseTitle,
                message: state.failure?.describe(l10n) ?? l10n.errorGeneric,
                onRetry: () =>
                    unawaited(context.read<ProductListCubit>().retry()),
              );
            case ProductListStatus.ready:
              return _ProductListBody(
                state: state,
                onSearchChanged: context.read<ProductListCubit>().search,
                onSell: (item) => unawaited(_confirmSell(context, item)),
                // Tapping a row opens the product, where every batch can be
                // read and edited.
                onEdit: (item) => context.push(AppRoutes.product(item.id)),
                onDelete: (item) => unawaited(_confirmDelete(context, item)),
                onAddScanned: (barcode) =>
                    context.push(AppRoutes.createWithBarcode(barcode)),
              );
          }
        },
      ),
    );
  }
}

/// Marks a development build in the app bar, and nothing at all otherwise.
class _FlavorChip extends StatelessWidget {
  const _FlavorChip();

  @override
  Widget build(BuildContext context) {
    if (!AppFlavor.current.isDev) return const SizedBox.shrink();

    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          'DEV',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: colorScheme.onErrorContainer,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

/// Bottom bar holding the two secondary actions around the scan button.
///
/// The notch is cut for the docked scan FAB, so the two buttons sit either side
/// of a gap rather than being spread edge to edge.
class _HomeActionBar extends StatelessWidget {
  const _HomeActionBar({required this.onAdd, required this.onViewHistory});

  final VoidCallback onAdd;
  final VoidCallback onViewHistory;

  /// Clearance for the docked FAB and its notch margin.
  static const double _notchWidth = 72;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          Expanded(
            child: _BarAction(
              icon: Icons.add,
              label: l10n.actionAddProduct,
              onPressed: onAdd,
            ),
          ),
          const SizedBox(width: _notchWidth),
          Expanded(
            child: _BarAction(
              icon: Icons.receipt_long_outlined,
              label: l10n.actionViewSaleHistory,
              onPressed: onViewHistory,
            ),
          ),
        ],
      ),
    );
  }
}

/// One labelled action inside [_HomeActionBar].
///
/// The label ellipsizes rather than overflowing: the Vietnamese strings
/// ("Thêm sản phẩm", "Lịch sử bán hàng") do not fit a narrow phone at a large
/// text scale, and the tooltip keeps them readable when they are clipped.
class _BarAction extends StatelessWidget {
  const _BarAction({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: TextButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 20),
        label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    );
  }
}

/// Dashboard, search field and product list for a loaded inventory.
class _ProductListBody extends StatelessWidget {
  const _ProductListBody({
    required this.state,
    required this.onSearchChanged,
    required this.onSell,
    required this.onEdit,
    required this.onDelete,
    required this.onAddScanned,
  });

  final ProductListState state;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<StockedProduct> onSell;
  final ValueChanged<StockedProduct> onEdit;
  final ValueChanged<StockedProduct> onDelete;

  /// Called with a scanned barcode that matched nothing, to create it.
  final ValueChanged<String> onAddScanned;

  /// Width above which the list becomes a multi-column grid.
  static const double _gridBreakpoint = 700;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final items = state.visibleStock;

    return LayoutBuilder(
      builder: (context, constraints) {
        final useGrid = constraints.maxWidth >= _gridBreakpoint;

        return CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              sliver: SliverToBoxAdapter(
                child: DashboardSummary(summary: state.summary),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              sliver: SliverToBoxAdapter(
                child: ProductSearchField(
                  query: state.query,
                  onChanged: onSearchChanged,
                ),
              ),
            ),
            if (state.hasNoProducts)
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyStateView(
                  icon: Icons.inventory_2_outlined,
                  title: l10n.emptyProductsTitle,
                  message: l10n.emptyProductsMessage,
                ),
              )
            else if (state.hasNoMatches)
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyStateView(
                  icon: Icons.search_off,
                  title: l10n.emptySearchTitle,
                  message: l10n.emptySearchMessage(state.query),
                  // Only offered for a scanned code. A typed query is not a
                  // barcode, so creating a product from it would be wrong.
                  action: state.canAddScannedProduct
                      ? FilledButton.icon(
                          onPressed: () => onAddScanned(state.scannedBarcode!),
                          icon: const Icon(Icons.add),
                          label: Text(l10n.actionAddScannedProduct),
                        )
                      : null,
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                sliver: useGrid
                    ? SliverGrid.builder(
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 520,
                              mainAxisExtent: 150,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                        itemCount: items.length,
                        itemBuilder: (context, index) =>
                            _buildItem(items[index]),
                      )
                    : SliverList.separated(
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) =>
                            _buildItem(items[index]),
                      ),
              ),
          ],
        );
      },
    );
  }

  /// Wraps a card in the swipe-to-delete affordance.
  ///
  /// The dismissal is confirmed through a dialog and the deletion is performed
  /// by the cubit, so `confirmDismiss` always returns `false`: the card is
  /// removed by the inventory stream emitting without it, never by the
  /// [Dismissible] itself.
  Widget _buildItem(StockedProduct item) {
    return Dismissible(
      key: ValueKey<int>(item.id),
      direction: DismissDirection.endToStart,
      background: const _DeleteBackground(),
      confirmDismiss: (_) async {
        onDelete(item);
        return false;
      },
      child: ProductCard(
        item: item,
        onTap: () => onEdit(item),
        onSell: () => onSell(item),
      ),
    );
  }
}

/// Red panel revealed while swiping a product card away.
class _DeleteBackground extends StatelessWidget {
  const _DeleteBackground();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(Icons.delete_outline, color: colorScheme.onErrorContainer),
    );
  }
}
