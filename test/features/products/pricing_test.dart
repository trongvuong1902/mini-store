import 'package:flutter_test/flutter_test.dart';
import 'package:owner_storage/features/products/domain/pricing.dart';

void main() {
  group('sellPriceFrom', () {
    test('applies the markup', () {
      expect(Pricing.sellPriceFrom(buyPrice: 10000, markupPercent: 50), 15000);
    });

    test('rounds to whole đồng', () {
      // 3.333 × 1.10 = 3666.3
      expect(Pricing.sellPriceFrom(buyPrice: 3333, markupPercent: 10), 3666);
    });

    test('a zero markup sells at cost', () {
      expect(Pricing.sellPriceFrom(buyPrice: 10000, markupPercent: 0), 10000);
    });

    test('a non-positive buy price has nothing to mark up', () {
      expect(Pricing.sellPriceFrom(buyPrice: 0, markupPercent: 50), 0);
    });
  });

  group('markupFrom', () {
    test('reads the markup back out of the two prices', () {
      expect(Pricing.markupFrom(buyPrice: 10000, sellPrice: 15000), 50);
    });

    test('is negative when selling below cost', () {
      expect(Pricing.markupFrom(buyPrice: 10000, sellPrice: 8000), -20);
    });

    test('returns null rather than dividing by zero', () {
      expect(Pricing.markupFrom(buyPrice: 0, sellPrice: 15000), isNull);
    });

    test('round trips through sellPriceFrom', () {
      const buyPrice = 12000.0;
      const markup = 35.0;
      final sell = Pricing.sellPriceFrom(
        buyPrice: buyPrice,
        markupPercent: markup,
      );
      expect(Pricing.markupFrom(buyPrice: buyPrice, sellPrice: sell), markup);
    });
  });

  group('format', () {
    test('drops a pointless decimal tail', () {
      expect(Pricing.format(50), '50');
    });

    test('keeps a meaningful fraction', () {
      expect(Pricing.format(12.5), '12.5');
    });
  });
}
