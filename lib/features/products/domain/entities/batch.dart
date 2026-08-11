import 'package:freezed_annotation/freezed_annotation.dart';

import '../pricing.dart';

part 'batch.freezed.dart';
part 'batch.g.dart';

/// One purchase of a product: units, at a cost, on a date.
///
/// Restocking adds a batch rather than overwriting the last one, so what each
/// lot cost survives. Batches sell oldest [inputDate] first.
@freezed
abstract class Batch with _$Batch {
  const Batch._();

  /// Creates a batch.
  const factory Batch({
    /// ObjectBox identifier; `0` means "not persisted yet".
    @Default(0) int id,

    /// Product this batch stocks.
    required int productId,

    /// Price paid per unit for this batch.
    required double buyPrice,

    /// Units of this batch still in stock. Never negative.
    required int quantity,

    /// When this batch was taken into stock.
    ///
    /// Defaults to the moment of entry and stays editable, so a lot entered
    /// late can still be dated correctly.
    required DateTime inputDate,

    /// Moment the batch was first stored.
    required DateTime createdAt,

    /// Moment the batch was last modified.
    required DateTime updatedAt,
  }) = _Batch;

  /// Creates a batch from its JSON representation.
  factory Batch.fromJson(Map<String, dynamic> json) => _$BatchFromJson(json);

  /// Whether this batch has never been persisted.
  bool get isNew => id == 0;

  /// Whether this batch has run out.
  bool get isOutOfStock => quantity <= 0;

  /// Capital tied up in what is left of this batch.
  double get stockValue => buyPrice * quantity;

  /// Whether [count] units can be sold from this batch.
  ///
  /// Re-checked inside a write transaction when the sale is recorded, so a
  /// dialog left open while stock changed cannot oversell.
  bool canSell(int count) => count > 0 && count <= quantity;

  /// The markup [sellPrice] represents over this batch's cost.
  double? markupAt(double sellPrice) =>
      Pricing.markupFrom(buyPrice: buyPrice, sellPrice: sellPrice);
}
