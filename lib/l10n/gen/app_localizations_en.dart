// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Office Drinks Manager';

  @override
  String get productsTitle => 'Products';

  @override
  String get saleHistoryTitle => 'Sale History';

  @override
  String get dashboardTotalProducts => 'Products';

  @override
  String get dashboardInventoryValue => 'Inventory value';

  @override
  String get dashboardPotentialRevenue => 'Potential revenue';

  @override
  String get dashboardPotentialProfit => 'Potential profit';

  @override
  String get searchHint => 'Search by name or barcode';

  @override
  String get searchClear => 'Clear search';

  @override
  String get emptyProductsTitle => 'No products yet';

  @override
  String get emptyProductsMessage =>
      'Tap Add product to scan a barcode and add your first product.';

  @override
  String get emptySearchTitle => 'No matches';

  @override
  String emptySearchMessage(String query) {
    return 'No product matches \"$query\".';
  }

  @override
  String get emptySalesTitle => 'No sales yet';

  @override
  String get emptySalesMessage =>
      'Sales are recorded here every time you sell a product.';

  @override
  String get labelBarcode => 'Barcode';

  @override
  String get labelName => 'Product name';

  @override
  String get labelBuyPrice => 'Buy price';

  @override
  String get labelSellPrice => 'Sell price';

  @override
  String get labelNotPriced => 'Not priced';

  @override
  String get actionSetPrice => 'Set price';

  @override
  String get dialogSetPriceTitle => 'Set sell price';

  @override
  String dashboardUnpriced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count products need a price',
      one: '1 product needs a price',
    );
    return '$_temp0';
  }

  @override
  String get labelQuantity => 'Quantity';

  @override
  String get labelProfit => 'Profit';

  @override
  String get labelQuantityShort => 'Qty';

  @override
  String get labelNoBarcode => 'No barcode';

  @override
  String get labelInStock => 'In stock';

  @override
  String get labelMarkupPercent => 'Markup';

  @override
  String get labelInputDate => 'Input date';

  @override
  String get labelAverageCost => 'Average cost';

  @override
  String get sectionBatches => 'Batches';

  @override
  String get badgeLowStock => 'Low stock';

  @override
  String get badgeOutOfStock => 'Out of stock';

  @override
  String badgeBatchCount(int count) {
    return '$count batches';
  }

  @override
  String get actionSell => 'Selling';

  @override
  String get actionUndo => 'Undo';

  @override
  String get actionAddProduct => 'Add product';

  @override
  String get actionAddBatch => 'Add batch';

  @override
  String get actionEditBatch => 'Edit batch';

  @override
  String get actionAddScannedProduct => 'Add this product';

  @override
  String get actionDecreaseQuantity => 'Decrease quantity';

  @override
  String get actionIncreaseQuantity => 'Increase quantity';

  @override
  String get actionEditProduct => 'Edit product';

  @override
  String get actionSave => 'Save';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionRetry => 'Retry';

  @override
  String get actionClose => 'Close';

  @override
  String get actionOk => 'OK';

  @override
  String get actionScanBarcode => 'Scan barcode';

  @override
  String get actionRescan => 'Scan again';

  @override
  String get actionEnterManually => 'Enter without scanning';

  @override
  String get actionOpenExisting => 'Open existing product';

  @override
  String get actionTakePhoto => 'Take photo';

  @override
  String get actionChooseFromGallery => 'Choose from gallery';

  @override
  String get actionRemovePhoto => 'Remove photo';

  @override
  String get actionAddPhoto => 'Add photo';

  @override
  String get actionChangePhoto => 'Change photo';

  @override
  String get actionViewSaleHistory => 'Sale history';

  @override
  String get sheetPhotoSourceTitle => 'Product photo';

  @override
  String dialogSellTitle(String name) {
    return 'Sell $name';
  }

  @override
  String get dialogSellListPrice => 'List price';

  @override
  String get dialogSellUnitPrice => 'Price per item';

  @override
  String get dialogSellChooseBatch => 'Which batch?';

  @override
  String get formExistingBatches => 'Already in stock';

  @override
  String batchSummary(String date, String price, int quantity) {
    return '$date · buy $price · qty $quantity';
  }

  @override
  String get dialogSellTotal => 'Total';

  @override
  String get dialogUndoTitle => 'Undo this sale?';

  @override
  String dialogUndoMessage(int quantity, String name) {
    return '$quantity × \"$name\" will be returned to stock and the sale removed from the history.';
  }

  @override
  String get dialogDeleteBatchTitle => 'Delete this batch?';

  @override
  String dialogDeleteBatchMessage(int quantity, String date) {
    return '$quantity units bought on $date will be removed.';
  }

  @override
  String get dialogDeleteTitle => 'Delete product?';

  @override
  String dialogDeleteMessage(String name) {
    return '\"$name\" will be removed from your inventory. Past sales are kept in the history.';
  }

  @override
  String get validationNameRequired => 'Product name is required.';

  @override
  String get validationNumberInvalid => 'Enter a valid number.';

  @override
  String get validationBuyPricePositive => 'Buy price must be greater than 0.';

  @override
  String get validationSellPriceGreaterThanBuy =>
      'Sell price must be greater than the buy price.';

  @override
  String get validationQuantityNonNegative => 'Quantity cannot be negative.';

  @override
  String get validationMarkupPositive => 'Markup must be greater than 0.';

  @override
  String get snackProductSaved => 'Product saved.';

  @override
  String snackProductDeleted(String name) {
    return '\"$name\" deleted.';
  }

  @override
  String snackSaleRecorded(int quantity, String name) {
    return 'Sold $quantity × $name.';
  }

  @override
  String snackBarcodeExists(String name) {
    return '\"$name\" already uses this barcode.';
  }

  @override
  String snackSaleUndone(String name) {
    return 'Sale of $name undone.';
  }

  @override
  String get errorDatabaseTitle => 'Database unavailable';

  @override
  String get errorDatabaseMessage =>
      'The local database could not be opened. Free up some storage and try again.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get errorOutOfStock => 'This product is out of stock.';

  @override
  String get errorNotPriced => 'Set a sell price before selling this product.';

  @override
  String get errorProductNotFound => 'This product no longer exists.';

  @override
  String get errorBatchNotFound => 'This batch no longer exists.';

  @override
  String get errorLastBatch => 'A product needs at least one batch.';

  @override
  String get errorCameraPermissionTitle => 'Camera access needed';

  @override
  String get errorCameraPermissionMessage =>
      'Allow camera access in your device settings to scan barcodes and take product photos.';

  @override
  String get errorPhotoPermissionTitle => 'Photo access needed';

  @override
  String get errorPhotoPermissionMessage =>
      'Allow photo library access in your device settings to pick a product photo.';

  @override
  String get errorScannerUnsupportedTitle => 'Scanning unavailable';

  @override
  String get errorScannerUnsupportedMessage =>
      'This device does not support barcode scanning. You can still enter the barcode by hand.';

  @override
  String get errorCameraUnavailable => 'The camera is currently unavailable.';

  @override
  String get errorImagePickerBusy =>
      'Another photo request is already in progress.';

  @override
  String get errorImageSaveFailed => 'The photo could not be saved.';

  @override
  String get scannerHint => 'Point the camera at the product barcode.';

  @override
  String get scannerToggleTorch => 'Toggle flashlight';

  @override
  String get scannerSwitchCamera => 'Switch camera';

  @override
  String saleQuantityAndUnitPrice(int quantity, String price) {
    return '$quantity × $price';
  }
}
