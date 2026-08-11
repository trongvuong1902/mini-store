import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// Application title shown in the app bar and task switcher.
  ///
  /// In en, this message translates to:
  /// **'Office Drinks Manager'**
  String get appTitle;

  /// No description provided for @productsTitle.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get productsTitle;

  /// No description provided for @saleHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Sale History'**
  String get saleHistoryTitle;

  /// No description provided for @dashboardTotalProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get dashboardTotalProducts;

  /// No description provided for @dashboardInventoryValue.
  ///
  /// In en, this message translates to:
  /// **'Inventory value'**
  String get dashboardInventoryValue;

  /// No description provided for @dashboardPotentialRevenue.
  ///
  /// In en, this message translates to:
  /// **'Potential revenue'**
  String get dashboardPotentialRevenue;

  /// No description provided for @dashboardPotentialProfit.
  ///
  /// In en, this message translates to:
  /// **'Potential profit'**
  String get dashboardPotentialProfit;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name or barcode'**
  String get searchHint;

  /// No description provided for @searchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get searchClear;

  /// No description provided for @emptyProductsTitle.
  ///
  /// In en, this message translates to:
  /// **'No products yet'**
  String get emptyProductsTitle;

  /// No description provided for @emptyProductsMessage.
  ///
  /// In en, this message translates to:
  /// **'Tap Add product to scan a barcode and add your first product.'**
  String get emptyProductsMessage;

  /// No description provided for @emptySearchTitle.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get emptySearchTitle;

  /// No description provided for @emptySearchMessage.
  ///
  /// In en, this message translates to:
  /// **'No product matches \"{query}\".'**
  String emptySearchMessage(String query);

  /// No description provided for @emptySalesTitle.
  ///
  /// In en, this message translates to:
  /// **'No sales yet'**
  String get emptySalesTitle;

  /// No description provided for @emptySalesMessage.
  ///
  /// In en, this message translates to:
  /// **'Sales are recorded here every time you sell a product.'**
  String get emptySalesMessage;

  /// No description provided for @labelBarcode.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get labelBarcode;

  /// No description provided for @labelName.
  ///
  /// In en, this message translates to:
  /// **'Product name'**
  String get labelName;

  /// No description provided for @labelBuyPrice.
  ///
  /// In en, this message translates to:
  /// **'Buy price'**
  String get labelBuyPrice;

  /// No description provided for @labelSellPrice.
  ///
  /// In en, this message translates to:
  /// **'Sell price'**
  String get labelSellPrice;

  /// No description provided for @labelNotPriced.
  ///
  /// In en, this message translates to:
  /// **'Not priced'**
  String get labelNotPriced;

  /// No description provided for @actionSetPrice.
  ///
  /// In en, this message translates to:
  /// **'Set price'**
  String get actionSetPrice;

  /// No description provided for @dialogSetPriceTitle.
  ///
  /// In en, this message translates to:
  /// **'Set sell price'**
  String get dialogSetPriceTitle;

  /// Dashboard note when some products have no sell price yet.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 product needs a price} other{{count} products need a price}}'**
  String dashboardUnpriced(int count);

  /// No description provided for @labelQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get labelQuantity;

  /// No description provided for @labelProfit.
  ///
  /// In en, this message translates to:
  /// **'Profit'**
  String get labelProfit;

  /// No description provided for @labelQuantityShort.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get labelQuantityShort;

  /// No description provided for @labelNoBarcode.
  ///
  /// In en, this message translates to:
  /// **'No barcode'**
  String get labelNoBarcode;

  /// No description provided for @labelInStock.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get labelInStock;

  /// No description provided for @labelMarkupPercent.
  ///
  /// In en, this message translates to:
  /// **'Markup'**
  String get labelMarkupPercent;

  /// No description provided for @labelInputDate.
  ///
  /// In en, this message translates to:
  /// **'Input date'**
  String get labelInputDate;

  /// No description provided for @labelAverageCost.
  ///
  /// In en, this message translates to:
  /// **'Average cost'**
  String get labelAverageCost;

  /// No description provided for @sectionBatches.
  ///
  /// In en, this message translates to:
  /// **'Batches'**
  String get sectionBatches;

  /// No description provided for @badgeLowStock.
  ///
  /// In en, this message translates to:
  /// **'Low stock'**
  String get badgeLowStock;

  /// No description provided for @badgeOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get badgeOutOfStock;

  /// No description provided for @badgeBatchCount.
  ///
  /// In en, this message translates to:
  /// **'{count} batches'**
  String badgeBatchCount(int count);

  /// No description provided for @actionSell.
  ///
  /// In en, this message translates to:
  /// **'Selling'**
  String get actionSell;

  /// No description provided for @actionUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get actionUndo;

  /// No description provided for @actionAddProduct.
  ///
  /// In en, this message translates to:
  /// **'Add product'**
  String get actionAddProduct;

  /// No description provided for @actionAddBatch.
  ///
  /// In en, this message translates to:
  /// **'Add batch'**
  String get actionAddBatch;

  /// No description provided for @actionEditBatch.
  ///
  /// In en, this message translates to:
  /// **'Edit batch'**
  String get actionEditBatch;

  /// No description provided for @actionAddScannedProduct.
  ///
  /// In en, this message translates to:
  /// **'Add this product'**
  String get actionAddScannedProduct;

  /// No description provided for @actionDecreaseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Decrease quantity'**
  String get actionDecreaseQuantity;

  /// No description provided for @actionIncreaseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Increase quantity'**
  String get actionIncreaseQuantity;

  /// No description provided for @actionEditProduct.
  ///
  /// In en, this message translates to:
  /// **'Edit product'**
  String get actionEditProduct;

  /// No description provided for @actionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @actionClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// No description provided for @actionOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get actionOk;

  /// No description provided for @actionScanBarcode.
  ///
  /// In en, this message translates to:
  /// **'Scan barcode'**
  String get actionScanBarcode;

  /// No description provided for @actionRescan.
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get actionRescan;

  /// No description provided for @actionEnterManually.
  ///
  /// In en, this message translates to:
  /// **'Enter without scanning'**
  String get actionEnterManually;

  /// No description provided for @actionOpenExisting.
  ///
  /// In en, this message translates to:
  /// **'Open existing product'**
  String get actionOpenExisting;

  /// No description provided for @actionTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get actionTakePhoto;

  /// No description provided for @actionChooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get actionChooseFromGallery;

  /// No description provided for @actionRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get actionRemovePhoto;

  /// No description provided for @actionAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get actionAddPhoto;

  /// No description provided for @actionChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get actionChangePhoto;

  /// No description provided for @actionViewSaleHistory.
  ///
  /// In en, this message translates to:
  /// **'Sale history'**
  String get actionViewSaleHistory;

  /// No description provided for @sheetPhotoSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Product photo'**
  String get sheetPhotoSourceTitle;

  /// No description provided for @dialogSellTitle.
  ///
  /// In en, this message translates to:
  /// **'Sell {name}'**
  String dialogSellTitle(String name);

  /// No description provided for @dialogSellListPrice.
  ///
  /// In en, this message translates to:
  /// **'List price'**
  String get dialogSellListPrice;

  /// No description provided for @dialogSellUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Price per item'**
  String get dialogSellUnitPrice;

  /// No description provided for @dialogSellChooseBatch.
  ///
  /// In en, this message translates to:
  /// **'Which batch?'**
  String get dialogSellChooseBatch;

  /// No description provided for @formExistingBatches.
  ///
  /// In en, this message translates to:
  /// **'Already in stock'**
  String get formExistingBatches;

  /// No description provided for @batchSummary.
  ///
  /// In en, this message translates to:
  /// **'{date} · buy {price} · qty {quantity}'**
  String batchSummary(String date, String price, int quantity);

  /// No description provided for @dialogSellTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get dialogSellTotal;

  /// No description provided for @dialogUndoTitle.
  ///
  /// In en, this message translates to:
  /// **'Undo this sale?'**
  String get dialogUndoTitle;

  /// No description provided for @dialogUndoMessage.
  ///
  /// In en, this message translates to:
  /// **'{quantity} × \"{name}\" will be returned to stock and the sale removed from the history.'**
  String dialogUndoMessage(int quantity, String name);

  /// No description provided for @dialogDeleteBatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this batch?'**
  String get dialogDeleteBatchTitle;

  /// No description provided for @dialogDeleteBatchMessage.
  ///
  /// In en, this message translates to:
  /// **'{quantity} units bought on {date} will be removed.'**
  String dialogDeleteBatchMessage(int quantity, String date);

  /// No description provided for @dialogDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete product?'**
  String get dialogDeleteTitle;

  /// No description provided for @dialogDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be removed from your inventory. Past sales are kept in the history.'**
  String dialogDeleteMessage(String name);

  /// No description provided for @validationNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Product name is required.'**
  String get validationNameRequired;

  /// No description provided for @validationNumberInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number.'**
  String get validationNumberInvalid;

  /// No description provided for @validationBuyPricePositive.
  ///
  /// In en, this message translates to:
  /// **'Buy price must be greater than 0.'**
  String get validationBuyPricePositive;

  /// No description provided for @validationSellPriceGreaterThanBuy.
  ///
  /// In en, this message translates to:
  /// **'Sell price must be greater than the buy price.'**
  String get validationSellPriceGreaterThanBuy;

  /// No description provided for @validationQuantityNonNegative.
  ///
  /// In en, this message translates to:
  /// **'Quantity cannot be negative.'**
  String get validationQuantityNonNegative;

  /// No description provided for @validationMarkupPositive.
  ///
  /// In en, this message translates to:
  /// **'Markup must be greater than 0.'**
  String get validationMarkupPositive;

  /// No description provided for @snackProductSaved.
  ///
  /// In en, this message translates to:
  /// **'Product saved.'**
  String get snackProductSaved;

  /// No description provided for @snackProductDeleted.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" deleted.'**
  String snackProductDeleted(String name);

  /// No description provided for @snackSaleRecorded.
  ///
  /// In en, this message translates to:
  /// **'Sold {quantity} × {name}.'**
  String snackSaleRecorded(int quantity, String name);

  /// No description provided for @snackBarcodeExists.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" already uses this barcode.'**
  String snackBarcodeExists(String name);

  /// No description provided for @snackSaleUndone.
  ///
  /// In en, this message translates to:
  /// **'Sale of {name} undone.'**
  String snackSaleUndone(String name);

  /// No description provided for @errorDatabaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Database unavailable'**
  String get errorDatabaseTitle;

  /// No description provided for @errorDatabaseMessage.
  ///
  /// In en, this message translates to:
  /// **'The local database could not be opened. Free up some storage and try again.'**
  String get errorDatabaseMessage;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @errorOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'This product is out of stock.'**
  String get errorOutOfStock;

  /// No description provided for @errorNotPriced.
  ///
  /// In en, this message translates to:
  /// **'Set a sell price before selling this product.'**
  String get errorNotPriced;

  /// No description provided for @errorProductNotFound.
  ///
  /// In en, this message translates to:
  /// **'This product no longer exists.'**
  String get errorProductNotFound;

  /// No description provided for @errorBatchNotFound.
  ///
  /// In en, this message translates to:
  /// **'This batch no longer exists.'**
  String get errorBatchNotFound;

  /// No description provided for @errorLastBatch.
  ///
  /// In en, this message translates to:
  /// **'A product needs at least one batch.'**
  String get errorLastBatch;

  /// No description provided for @errorCameraPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera access needed'**
  String get errorCameraPermissionTitle;

  /// No description provided for @errorCameraPermissionMessage.
  ///
  /// In en, this message translates to:
  /// **'Allow camera access in your device settings to scan barcodes and take product photos.'**
  String get errorCameraPermissionMessage;

  /// No description provided for @errorPhotoPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo access needed'**
  String get errorPhotoPermissionTitle;

  /// No description provided for @errorPhotoPermissionMessage.
  ///
  /// In en, this message translates to:
  /// **'Allow photo library access in your device settings to pick a product photo.'**
  String get errorPhotoPermissionMessage;

  /// No description provided for @errorScannerUnsupportedTitle.
  ///
  /// In en, this message translates to:
  /// **'Scanning unavailable'**
  String get errorScannerUnsupportedTitle;

  /// No description provided for @errorScannerUnsupportedMessage.
  ///
  /// In en, this message translates to:
  /// **'This device does not support barcode scanning. You can still enter the barcode by hand.'**
  String get errorScannerUnsupportedMessage;

  /// No description provided for @errorCameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The camera is currently unavailable.'**
  String get errorCameraUnavailable;

  /// No description provided for @errorImagePickerBusy.
  ///
  /// In en, this message translates to:
  /// **'Another photo request is already in progress.'**
  String get errorImagePickerBusy;

  /// No description provided for @errorImageSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'The photo could not be saved.'**
  String get errorImageSaveFailed;

  /// No description provided for @scannerHint.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the product barcode.'**
  String get scannerHint;

  /// No description provided for @scannerToggleTorch.
  ///
  /// In en, this message translates to:
  /// **'Toggle flashlight'**
  String get scannerToggleTorch;

  /// No description provided for @scannerSwitchCamera.
  ///
  /// In en, this message translates to:
  /// **'Switch camera'**
  String get scannerSwitchCamera;

  /// No description provided for @saleQuantityAndUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'{quantity} × {price}'**
  String saleQuantityAndUnitPrice(int quantity, String price);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
