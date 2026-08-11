import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/app_failure.dart';
import '../../domain/entities/sale.dart';
import '../../domain/repositories/sale_repository.dart';
import '../../domain/usecases/undo_sale.dart';
import 'sale_history_state.dart';

/// Drives the sale history screen.
///
/// Like the product list, the history is observed rather than polled: recording
/// a sale anywhere in the application pushes an update here.
class SaleHistoryCubit extends Cubit<SaleHistoryState> {
  /// Creates the cubit and immediately starts observing the history.
  SaleHistoryCubit(this._saleRepository, this._undoSale)
    : super(const SaleHistoryState()) {
    _observeSales();
  }

  final SaleRepository _saleRepository;
  final UndoSaleUseCase _undoSale;

  StreamSubscription<List<Sale>>? _subscription;

  /// Reverses [sale], returning its units to stock and dropping the row.
  ///
  /// The watched history stream removes the row on its own once the delete
  /// lands, so there is nothing to update here beyond the notification.
  Future<void> undo(Sale sale) async {
    try {
      await _undoSale(sale);
      if (isClosed) return;
      emit(state.copyWith(lastUndone: sale, actionFailure: null));
    } on Exception catch (error) {
      if (isClosed) return;
      emit(state.copyWith(actionFailure: AppFailure.from(error)));
    }
  }

  /// Clears the one-shot notification after the page has shown it.
  void consumeNotifications() {
    if (!state.hasNotification) return;
    emit(state.copyWith(actionFailure: null, lastUndone: null));
  }

  /// Re-subscribes to the history after a load failure.
  Future<void> retry() async {
    await _subscription?.cancel();
    _subscription = null;
    emit(state.copyWith(status: SaleHistoryStatus.loading, failure: null));
    _observeSales();
  }

  void _observeSales() {
    _subscription = _saleRepository.watchSales().listen(
      (sales) {
        emit(
          state.copyWith(
            status: SaleHistoryStatus.ready,
            sales: sales,
            failure: null,
          ),
        );
      },
      onError: (Object error) {
        emit(
          state.copyWith(
            status: SaleHistoryStatus.failure,
            failure: AppFailure.from(error),
          ),
        );
      },
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
