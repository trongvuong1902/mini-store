/// A rule the product form rejected.
///
/// The validators return this instead of a message so the domain layer stays
/// free of localisation concerns; the form turns each case into translated text
/// through `ProductFieldErrorL10n`.
enum ProductFieldError {
  /// The product name was left blank.
  nameRequired,

  /// The value could not be read as a number.
  numberInvalid,

  /// The buy price was zero or negative.
  buyPriceNotPositive,

  /// The sell price was not strictly greater than the buy price.
  sellPriceNotAboveBuyPrice,

  /// The quantity was negative.
  quantityNegative,

  /// The markup percentage was zero or negative.
  markupNotPositive,
}

/// Validation and parsing rules for the product form.
///
/// These are pure functions with no dependency on Flutter, which lets the same
/// rules run inside the field validators *and* again in the cubit before a
/// save. Duplicating the rules in the widget layer is exactly what this avoids.
abstract final class ProductValidator {
  /// Reads a monetary amount typed by the user.
  ///
  /// Input fields restrict typing to digits, but pasted text may still contain
  /// grouping separators, so those are stripped before parsing. Vietnamese đồng
  /// amounts have no fractional part, so the result is always a whole number.
  ///
  /// Returns `null` when [raw] holds no digits at all.
  static double? parsePrice(String? raw) {
    final digits = _digitsOf(raw);
    if (digits.isEmpty) return null;
    final parsed = int.tryParse(digits);
    return parsed?.toDouble();
  }

  /// Reads a stock quantity typed by the user.
  ///
  /// Returns `null` when [raw] holds no digits at all.
  static int? parseQuantity(String? raw) {
    final digits = _digitsOf(raw);
    if (digits.isEmpty) return null;
    return int.tryParse(digits);
  }

  /// Reads a markup percentage typed by the user.
  ///
  /// Unlike a đồng amount a percentage may be fractional, so one decimal
  /// separator — `.` or `,` — is kept and any grouping is dropped.
  ///
  /// Returns `null` when [raw] holds no readable number.
  static double? parsePercent(String? raw) {
    if (raw == null) return null;
    final normalized = raw.trim().replaceAll(',', '.');
    final cleaned = normalized.replaceAll(RegExp(r'[^0-9.]'), '');
    if (cleaned.isEmpty) return null;

    // Keep only the first separator: "1.2.3" is a typo, not a number.
    final parts = cleaned.split('.');
    final candidate = parts.length <= 1
        ? cleaned
        : '${parts.first}.${parts.sublist(1).join()}';

    return double.tryParse(candidate);
  }

  /// Validates the markup percentage.
  ///
  /// It must be a number greater than zero, which mirrors the rule that the
  /// sell price must beat the buy price.
  static ProductFieldError? validateMarkupPercent(String? raw) {
    final value = parsePercent(raw);
    if (value == null) return ProductFieldError.numberInvalid;
    if (value <= 0) return ProductFieldError.markupNotPositive;
    return null;
  }

  /// Validates the product name. It must not be blank.
  static ProductFieldError? validateName(String? raw) {
    if (raw == null || raw.trim().isEmpty) {
      return ProductFieldError.nameRequired;
    }
    return null;
  }

  /// Validates the buy price. It must be a number greater than zero.
  static ProductFieldError? validateBuyPrice(String? raw) {
    final value = parsePrice(raw);
    if (value == null) return ProductFieldError.numberInvalid;
    if (value <= 0) return ProductFieldError.buyPriceNotPositive;
    return null;
  }

  /// Validates the sell price against the buy price entered in [buyPriceRaw].
  ///
  /// It must be a number and strictly greater than the buy price — selling at
  /// or below cost is treated as a typing mistake, not a business decision.
  static ProductFieldError? validateSellPrice(
    String? raw, {
    required double buyPrice,
  }) {
    final value = parsePrice(raw);
    if (value == null) return ProductFieldError.numberInvalid;

    // Without a cost there is nothing to be above. That happens for a product
    // whose stock has all sold and which has no batch left to fall back on —
    // rare, but not the sell price's fault to report.
    if (buyPrice <= 0) return null;

    if (value <= buyPrice) return ProductFieldError.sellPriceNotAboveBuyPrice;
    return null;
  }

  /// Validates the stock quantity. It must be a number and not negative.
  static ProductFieldError? validateQuantity(String? raw) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.startsWith('-')) return ProductFieldError.quantityNegative;
    final value = parseQuantity(raw);
    if (value == null) return ProductFieldError.numberInvalid;
    if (value < 0) return ProductFieldError.quantityNegative;
    return null;
  }

  /// Returns only the decimal digits contained in [raw].
  static String _digitsOf(String? raw) {
    if (raw == null) return '';
    return raw.replaceAll(RegExp(r'[^0-9]'), '');
  }
}
