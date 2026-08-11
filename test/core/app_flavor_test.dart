import 'package:flutter_test/flutter_test.dart';
import 'package:owner_storage/core/config/app_flavor.dart';

void main() {
  test('recognises the two flavor names', () {
    expect(AppFlavor.fromName('dev'), AppFlavor.dev);
    expect(AppFlavor.fromName('prod'), AppFlavor.prod);
  });

  test('is forgiving about case and whitespace', () {
    expect(AppFlavor.fromName(' PROD '), AppFlavor.prod);
    expect(AppFlavor.fromName('Dev'), AppFlavor.dev);
  });

  test('an absent flavor is dev, never prod', () {
    expect(
      AppFlavor.fromName(null),
      AppFlavor.dev,
      reason: 'a forgotten --flavor must not pass for production',
    );
    expect(AppFlavor.fromName(''), AppFlavor.dev);
  });

  test('an unrecognised flavor falls back to dev', () {
    expect(AppFlavor.fromName('staging'), AppFlavor.dev);
  });

  test('isDev only holds for dev', () {
    expect(AppFlavor.dev.isDev, isTrue);
    expect(AppFlavor.prod.isDev, isFalse);
  });

  test('an un-flavoured test binary runs as dev', () {
    // `flutter test` passes no --flavor, so the compile-time constant is null.
    expect(AppFlavor.current, AppFlavor.dev);
  });
}
