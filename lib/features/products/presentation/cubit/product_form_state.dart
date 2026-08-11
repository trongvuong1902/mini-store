import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/app_failure.dart';
import '../../domain/entities/batch.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/stocked_product.dart';

part 'product_form_state.freezed.dart';

/// Lifecycle of the add/edit product form.
enum ProductFormStatus {
  /// The form is loading the product it should edit.
  loading,

  /// The form is ready for input.
  ready,

  /// The product to edit no longer exists.
  notFound,
}

/// State rendered by the add/edit product screen.
///
/// Free-text fields (name, prices, quantity) are *not* held here: they live in
/// the form's `TextEditingController`s and are handed to the cubit on submit.
/// Keeping them out of the state avoids re-emitting on every keystroke, while
/// the values that are not plain text — the barcode filled in by the scanner,
/// the chosen photo, the input date, the product being edited — are owned by
/// the cubit.
///
/// Creating a product also creates its first batch, so the stock fields appear
/// only in that mode; editing changes product-level fields alone, because
/// batches are edited on the detail screen.
@freezed
abstract class ProductFormState with _$ProductFormState {
  const ProductFormState._();

  /// Creates the form state.
  const factory ProductFormState({
    /// Whether the form is loading, ready, or pointed at a deleted product.
    @Default(ProductFormStatus.loading) ProductFormStatus status,

    /// The product being edited, or `null` when creating a new one.
    Product? product,

    /// Barcode currently attached to the form.
    @Default('') String barcode,

    /// File name of the photo currently attached to the form.
    String? imageFileName,

    /// Input date of the first batch, when creating.
    ///
    /// Defaults to now and is editable. `null` while loading, and unused when
    /// editing an existing product.
    DateTime? inputDate,

    /// The product this barcode already belongs to, when creating from a scan.
    ///
    /// Drives the "already in stock" list and the recommended prices.
    StockedProduct? existing,

    /// Whether a photo is being picked and copied into local storage.
    @Default(false) bool isPickingImage,

    /// Whether the form is being written to the database.
    @Default(false) bool isSaving,

    /// Set when an action failed; shown once, then cleared.
    AppFailure? failure,

    /// Set once the product has been written; the page pops on this.
    Product? savedProduct,
  }) = _ProductFormState;

  /// Whether the form edits an existing product rather than creating one.
  bool get isEditing => product != null;

  /// Whether this adds a batch to a product the scanned barcode already names.
  ///
  /// Distinct from [isEditing]: the product is not being changed at all, only
  /// stocked again — so its name and photo are shown rather than offered for
  /// editing, and submitting writes a batch and nothing else.
  bool get isRestocking => product == null && existing != null;

  /// Whether the form currently has a photo attached.
  bool get hasImage => imageFileName != null && imageFileName!.isNotEmpty;

  /// Whether any long-running action is in flight.
  bool get isBusy => isSaving || isPickingImage;

  /// Batches already stocked under this barcode, newest first.
  ///
  /// A purchase history: the top line is the one whose prices are recommended.
  List<Batch> get existingBatches {
    final batches = existing?.batches ?? const <Batch>[];
    return [...batches].reversed.toList(growable: false);
  }

  /// Whether the scanned barcode is already stocked.
  bool get hasExistingBatches => existingBatches.isNotEmpty;

  /// The batch whose buy price the form recommends: the last one bought.
  Batch? get recommendedFrom =>
      existingBatches.isEmpty ? null : existingBatches.first;
}
