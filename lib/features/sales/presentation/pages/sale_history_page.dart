import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injector.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/widgets/app_error_view.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/sale.dart';
import '../cubit/sale_history_cubit.dart';
import '../cubit/sale_history_state.dart';
import '../widgets/sale_tile.dart';

/// Screen listing every recorded sale, newest first.
class SaleHistoryPage extends StatelessWidget {
  /// Creates the sale history screen.
  const SaleHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SaleHistoryCubit>(
      create: (_) => getIt<SaleHistoryCubit>(),
      child: const _SaleHistoryView(),
    );
  }
}

class _SaleHistoryView extends StatelessWidget {
  const _SaleHistoryView();

  /// Width above which the history becomes a multi-column grid.
  static const double _gridBreakpoint = 700;

  /// Confirms and then reverses [sale].
  ///
  /// Unlike the undo action on the snack bar right after a sale, this one asks
  /// first: a sale being taken back days later is a considered decision, not a
  /// slip of the thumb, and it moves stock as well as history.
  Future<void> _confirmUndo(BuildContext context, Sale sale) async {
    final cubit = context.read<SaleHistoryCubit>();
    final l10n = AppLocalizations.of(context);

    final confirmed = await ConfirmDialog.show(
      context,
      title: l10n.dialogUndoTitle,
      message: l10n.dialogUndoMessage(sale.quantity, sale.productName),
      confirmLabel: l10n.actionUndo,
      isDestructive: false,
    );

    if (confirmed) {
      await cubit.undo(sale);
    }
  }

  void _handleNotifications(BuildContext context, SaleHistoryState state) {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);

    final failure = state.actionFailure;
    if (failure != null) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(failure.describe(l10n))));
    }

    final undone = state.lastUndone;
    if (undone != null) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(l10n.snackSaleUndone(undone.productName))),
        );
    }

    context.read<SaleHistoryCubit>().consumeNotifications();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.saleHistoryTitle)),
      body: BlocConsumer<SaleHistoryCubit, SaleHistoryState>(
        // As on the home screen, compare the notification values themselves:
        // the history stream re-emits right after an undo and would otherwise
        // replay the same snack bar.
        listenWhen: (previous, current) =>
            current.hasNotification &&
            (previous.lastUndone != current.lastUndone ||
                previous.actionFailure != current.actionFailure),
        listener: _handleNotifications,
        builder: (context, state) {
          switch (state.status) {
            case SaleHistoryStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case SaleHistoryStatus.failure:
              return AppErrorView(
                title: l10n.errorDatabaseTitle,
                message: state.failure?.describe(l10n) ?? l10n.errorGeneric,
                onRetry: () =>
                    unawaited(context.read<SaleHistoryCubit>().retry()),
              );
            case SaleHistoryStatus.ready:
              if (state.isEmpty) {
                return EmptyStateView(
                  icon: Icons.receipt_long_outlined,
                  title: l10n.emptySalesTitle,
                  message: l10n.emptySalesMessage,
                );
              }
              return LayoutBuilder(
                builder: (context, constraints) {
                  final useGrid = constraints.maxWidth >= _gridBreakpoint;
                  const padding = EdgeInsets.all(16);

                  Widget buildTile(int index) {
                    final sale = state.sales[index];
                    return SaleTile(
                      sale: sale,
                      onUndo: () => unawaited(_confirmUndo(context, sale)),
                    );
                  }

                  if (useGrid) {
                    return GridView.builder(
                      padding: padding,
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 520,
                            mainAxisExtent: 120,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                      itemCount: state.sales.length,
                      itemBuilder: (context, index) => buildTile(index),
                    );
                  }

                  return ListView.separated(
                    padding: padding,
                    itemCount: state.sales.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) => buildTile(index),
                  );
                },
              );
          }
        },
      ),
    );
  }
}
