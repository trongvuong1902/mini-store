import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// Locale-aware formatting of the values shown throughout the application.
///
/// Money is always rendered in Vietnamese đồng using the `vi_VN` pattern, even
/// when the interface language is English: the amounts are đồng regardless of
/// the reader, and mixing separator conventions for the same currency reads as
/// a bug. Dates, by contrast, follow the interface language.
///
/// Instances are cached per locale because building an [NumberFormat] or
/// [DateFormat] is comparatively expensive and these are used inside `build`.
class AppFormatters {
  AppFormatters._(String localeName)
    : _localeName = localeName,
      _currency = NumberFormat.currency(
        locale: _vietnameseLocale,
        symbol: '₫',
        decimalDigits: 0,
      ),
      _decimal = NumberFormat.decimalPattern(_vietnameseLocale),
      _dateOnly = DateFormat.yMMMd(localeName),
      _date = DateFormat.yMMMd(localeName).add_Hm();

  static const String _vietnameseLocale = 'vi_VN';
  static final Map<String, AppFormatters> _cache = <String, AppFormatters>{};

  final String _localeName;
  final NumberFormat _currency;
  final NumberFormat _decimal;
  final DateFormat _dateOnly;
  final DateFormat _date;

  /// Returns the formatters for [locale], reusing a cached instance when
  /// possible.
  factory AppFormatters.of(Locale locale) {
    final name = locale.toLanguageTag().replaceAll('-', '_');
    return _cache.putIfAbsent(name, () => AppFormatters._(name));
  }

  /// The locale these formatters were built for.
  String get localeName => _localeName;

  /// Formats [amount] as a đồng amount, e.g. `15.000 ₫`.
  String currency(double amount) => _currency.format(amount);

  /// Formats [amount] as a signed đồng amount, e.g. `+5.000 ₫`.
  ///
  /// Used for profit figures, where the sign carries meaning.
  String signedCurrency(double amount) {
    final formatted = currency(amount.abs());
    if (amount > 0) return '+$formatted';
    if (amount < 0) return '-$formatted';
    return formatted;
  }

  /// Formats a whole number with grouping separators, e.g. `1.250`.
  String integer(int value) => _decimal.format(value);

  /// Formats [value] as a date and time in the interface language.
  String dateTime(DateTime value) => _date.format(value);

  /// Formats [value] as a date alone, for figures like the stock-in date where
  /// the time of day carries no meaning.
  String date(DateTime value) => _dateOnly.format(value);
}

/// Convenience access to [AppFormatters] from a widget tree.
extension AppFormattersContext on BuildContext {
  /// The formatters matching the locale currently in effect.
  AppFormatters get formatters =>
      AppFormatters.of(Localizations.localeOf(this));
}
