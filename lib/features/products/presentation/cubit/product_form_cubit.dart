import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/error/app_failure.dart';
import '../../../../core/services/image_picker_service.dart';
import '../../../../core/services/image_storage_service.dart';
import '../../domain/entities/batch.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/validators/product_validator.dart';
import 'product_form_state.dart';

/// Drives the add/edit product screen.
///
/// The cubit owns everything that is not plain text input: loading the product
/// being edited, the scanned barcode, picking and persisting the photo, the
/// input date of the first batch, and the save itself. Field validation is
/// delegated to [ProductValidator] so the same rules apply to the live field
/// validators and to [submit].
class ProductFormCubit extends Cubit<ProductFormState> {
  /// Creates the cubit for a create-or-edit session.
  ProductFormCubit(
    this._productRepository,
    this._imagePicker,
    this._imageStorage, {
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now,
       super(const ProductFormState());

  final ProductRepository _productRepository;
  final ImagePickerService _imagePicker;
  final ImageStorageService _imageStorage;
  final DateTime Function() _now;

  /// Photo the user picked during this session but has not saved yet.
  ///
  /// Tracked so it can be deleted again if the session is abandoned, which
  /// keeps orphaned files out of the images directory.
  String? _unsavedImageFileName;

  /// Whether the session completed with a successful save.
  bool _saved = false;

  /// Prepares the form.
  ///
  /// Pass [productId] to edit an existing product, or leave it `null` to create
  /// one — optionally prefilled with a scanned [initialBarcode].
  Future<void> load({int? productId, String? initialBarcode}) async {
    if (productId == null || productId == 0) {
      await _loadForCreate(initialBarcode?.trim() ?? '');
      return;
    }

    emit(const ProductFormState());

    try {
      final stocked = await _productRepository.findById(productId);
      if (isClosed) return;

      if (stocked == null) {
        emit(const ProductFormState(status: ProductFormStatus.notFound));
        return;
      }
      emit(
        ProductFormState(
          status: ProductFormStatus.ready,
          product: stocked.product,
          barcode: stocked.barcode,
          imageFileName: stocked.imageFileName,
        ),
      );
    } on Exception catch (error) {
      if (isClosed) return;
      emit(
        ProductFormState(
          status: ProductFormStatus.ready,
          failure: AppFailure.from(error),
          inputDate: _now(),
        ),
      );
    }
  }

  /// Prepares a blank form, carrying over what is already known about
  /// [barcode].
  ///
  /// Scanning a barcode that is already stocked means a restock, so the name
  /// and photo come across and the prices are recommended from the last batch
  /// bought. Quantity is deliberately left blank — that is the one number the
  /// user must supply — and the input date defaults to today.
  Future<void> _loadForCreate(String barcode) async {
    final blank = ProductFormState(
      status: ProductFormStatus.ready,
      barcode: barcode,
      inputDate: _now(),
    );

    if (barcode.isEmpty) {
      emit(blank);
      return;
    }

    emit(const ProductFormState());

    try {
      final existing = await _productRepository.findByBarcode(barcode);
      if (isClosed) return;

      if (existing == null) {
        emit(blank);
        return;
      }

      emit(
        blank.copyWith(
          imageFileName: existing.imageFileName,
          existing: existing,
        ),
      );
    } on Exception catch (error) {
      if (isClosed) return;
      emit(blank.copyWith(failure: AppFailure.from(error)));
    }
  }

  /// Attaches [barcode] to the form, typically after a scan.
  void setBarcode(String barcode) {
    emit(state.copyWith(barcode: barcode.trim(), failure: null));
  }

  /// Sets the date the first batch was taken into stock.
  void setInputDate(DateTime date) {
    emit(state.copyWith(inputDate: date, failure: null));
  }

  /// Picks a photo from [source] and copies it into local storage.
  ///
  /// The photo is persisted immediately so the form can show a real preview;
  /// [close] cleans it up if the user leaves without saving.
  Future<void> pickImage(ImageSource source) async {
    if (state.isBusy) return;
    emit(state.copyWith(isPickingImage: true, failure: null));

    try {
      final picked = await _imagePicker.pick(source);
      if (picked == null) {
        emit(state.copyWith(isPickingImage: false));
        return;
      }

      final fileName = await _imageStorage.persist(picked);
      await _discardUnsavedImage();
      _unsavedImageFileName = fileName;

      emit(state.copyWith(isPickingImage: false, imageFileName: fileName));
    } on Exception catch (error) {
      emit(
        state.copyWith(isPickingImage: false, failure: AppFailure.from(error)),
      );
    }
  }

  /// Detaches the current photo from the form.
  Future<void> removeImage() async {
    await _discardUnsavedImage();
    emit(state.copyWith(imageFileName: null, failure: null));
  }

  /// Validates the submitted values and writes the product.
  ///
  /// Three shapes, distinguished by what the state already holds:
  ///
  /// - **Editing** ([ProductFormState.product] set) writes the product's
  ///   identity alone. Stock is edited on the detail screen, so [buyPrice] and
  ///   [quantity] are ignored.
  /// - **Restocking** ([ProductFormState.existing] set) writes *only* a new
  ///   batch against the product that already owns the barcode. Nothing about
  ///   the product itself is touched — a restock changes how much is in the
  ///   cupboard, never what the thing is.
  /// - **Creating** writes a new product and its first batch.
  ///
  /// A created product has no sell price: [Product.sellPrice] stays `null`
  /// until it is priced on the detail screen.
  ///
  /// The field validators have already run in the form, but they are re-run
  /// here so a programmatic submit can never bypass them.
  Future<void> submit({
    required String name,
    required String buyPrice,
    required String quantity,
  }) async {
    if (state.isBusy) return;

    final isEditing = state.isEditing;
    final restockOf = isEditing ? null : state.existing?.product;
    final needsBatch = !isEditing;

    final buyPriceValue = ProductValidator.parsePrice(buyPrice);
    final quantityValue = ProductValidator.parseQuantity(quantity);

    final isValid =
        // A restock does not retype the name, so there is none to validate.
        (restockOf != null || ProductValidator.validateName(name) == null) &&
        (!needsBatch ||
            (ProductValidator.validateBuyPrice(buyPrice) == null &&
                ProductValidator.validateQuantity(quantity) == null));

    if (!isValid ||
        (needsBatch && (buyPriceValue == null || quantityValue == null))) {
      // The form widget renders the per-field messages; nothing to add here.
      return;
    }

    emit(state.copyWith(isSaving: true, failure: null));

    final existing = state.product;
    final timestamp = _now();

    try {
      // Restocking writes no product at all. Saving one would mean handing
      // saveProduct a barcode it already owns, and it would also let the form's
      // fields overwrite the name and photo. saveBatch touches the product's
      // updatedAt for us, so the home list still reorders.
      final saved =
          restockOf ??
          await _productRepository.saveProduct(
            (existing ??
                    Product(
                      name: name,
                      createdAt: timestamp,
                      updatedAt: timestamp,
                    ))
                .copyWith(
                  barcode: state.barcode,
                  name: name,
                  imageFileName: state.imageFileName,
                ),
          );
      final productId = saved.id;

      if (needsBatch) {
        // Stock always arrives as a batch: a new product's first, or another
        // one alongside what a restocked product already holds.
        await _productRepository.saveBatch(
          Batch(
            productId: productId,
            buyPrice: buyPriceValue!,
            quantity: quantityValue!,
            inputDate: state.inputDate ?? timestamp,
            createdAt: timestamp,
            updatedAt: timestamp,
          ),
        );
      }

      // The replaced photo is only removed once the new one is safely stored.
      final replaced = existing?.imageFileName;
      if (replaced != null && replaced != saved.imageFileName) {
        await _imageStorage.delete(replaced);
      }

      _saved = true;
      _unsavedImageFileName = null;
      if (isClosed) return;
      emit(
        state.copyWith(isSaving: false, savedProduct: saved, product: saved),
      );
    } on Exception catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isSaving: false, failure: AppFailure.from(error)));
    }
  }

  /// Clears the one-shot failure after the page has shown it.
  void consumeFailure() {
    if (state.failure == null) return;
    emit(state.copyWith(failure: null));
  }

  /// Deletes a photo picked in this session that was never saved.
  Future<void> _discardUnsavedImage() async {
    final pending = _unsavedImageFileName;
    if (pending == null) return;
    _unsavedImageFileName = null;
    await _imageStorage.delete(pending);
  }

  @override
  Future<void> close() async {
    if (!_saved) {
      await _discardUnsavedImage();
    }
    return super.close();
  }
}
