/// Conversions between a buy price, a markup percentage and a sell price.
///
/// Kept as pure functions in one place because the product form drives both
/// directions from them — typing a markup fills the sell price, typing a sell
/// price fills the markup — and they must agree exactly or the two fields
/// fight each other.
abstract final class Pricing {
  /// The sell price for [buyPrice] marked up by [markupPercent].
  ///
  /// Rounded to whole đồng, which is the only denomination the app deals in.
  /// Returns `0` for a non-positive [buyPrice]: there is nothing to mark up.
  static double sellPriceFrom({
    required double buyPrice,
    required double markupPercent,
  }) {
    if (buyPrice <= 0) return 0;
    return (buyPrice * (1 + markupPercent / 100)).roundToDouble();
  }

  /// The markup [sellPrice] represents over [buyPrice], as a percentage.
  ///
  /// Returns `null` when [buyPrice] is not positive — a markup over nothing is
  /// undefined, and the caller should leave the field alone rather than show a
  /// meaningless number.
  ///
  /// The result is rounded to two decimals so that a price the user typed by
  /// hand does not produce a percentage with a long fractional tail.
  static double? markupFrom({
    required double buyPrice,
    required double sellPrice,
  }) {
    if (buyPrice <= 0) return null;
    final percent = (sellPrice - buyPrice) / buyPrice * 100;
    return (percent * 100).roundToDouble() / 100;
  }

  /// Formats [percent] for a text field: `50` rather than `50.0`.
  static String format(double percent) {
    if (percent == percent.roundToDouble()) return percent.toStringAsFixed(0);
    return percent
        .toStringAsFixed(2)
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
  }
}
