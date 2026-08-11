import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/app_failure.dart';
import '../../domain/entities/sale.dart';

part 'sale_history_state.freezed.dart';

/// Loading state of the sale history.
enum SaleHistoryStatus {
  /// The first batch of sales has not arrived yet.
  loading,

  /// Sales are available and up to date.
  ready,

  /// The history could not be read.
  failure,
}

/// State rendered by the sale history screen.
@freezed
abstract class SaleHistoryState with _$SaleHistoryState {
  const SaleHistoryState._();

  /// Creates the sale history state.
  const factory SaleHistoryState({
    /// Whether the history is still loading, ready, or failed to load.
    @Default(SaleHistoryStatus.loading) SaleHistoryStatus status,

    /// Every recorded sale, newest first.
    @Default(<Sale>[]) List<Sale> sales,

    /// Set when the history could not be read; the list is replaced by an
    /// error view.
    AppFailure? failure,

    /// Set when an undo failed; shown once, then cleared.
    AppFailure? actionFailure,

    /// Set right after a sale was undone; shown once, then cleared.
    Sale? lastUndone,
  }) = _SaleHistoryState;

  /// Whether no sale has been recorded yet.
  bool get isEmpty => sales.isEmpty;

  /// Whether a one-shot notification is waiting to be shown.
  bool get hasNotification => actionFailure != null || lastUndone != null;
}
