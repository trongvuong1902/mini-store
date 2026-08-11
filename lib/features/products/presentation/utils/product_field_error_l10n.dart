import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/validators/product_validator.dart';

/// Turns a [ProductFieldError] into the message shown under the field.
///
/// The switch is exhaustive over the enum, so adding a rule to
/// [ProductValidator] without translating it stops the build.
extension ProductFieldErrorL10n on ProductFieldError {
  /// The localised message for this validation error.
  String message(AppLocalizations l10n) => switch (this) {
    ProductFieldError.nameRequired => l10n.validationNameRequired,
    ProductFieldError.numberInvalid => l10n.validationNumberInvalid,
    ProductFieldError.buyPriceNotPositive => l10n.validationBuyPricePositive,
    ProductFieldError.sellPriceNotAboveBuyPrice =>
      l10n.validationSellPriceGreaterThanBuy,
    ProductFieldError.quantityNegative => l10n.validationQuantityNonNegative,
    ProductFieldError.markupNotPositive => l10n.validationMarkupPositive,
  };
}
