import 'package:flutter/services.dart' show appFlavor;

/// The build variant this copy of the app was compiled as.
///
/// Selected with Flutter's `--flavor` option, which sets the compile-time
/// constant [appFlavor]; nothing needs to be passed through `--dart-define` and
/// there is no separate entrypoint per flavor.
///
/// The flavors differ in identity rather than behaviour: [dev] carries a `.dev`
/// suffix on its application id, so it installs alongside [prod] with its own
/// ObjectBox store and its own photo directory. Testing a restock never touches
/// the real stock.
enum AppFlavor {
  /// On-device debugging. Marked in the interface so it cannot be mistaken for
  /// the real thing.
  dev,

  /// Release builds, including everything shipped through TestFlight.
  prod;

  /// The flavor this build was compiled with.
  static AppFlavor get current => fromName(appFlavor);

  /// Parses a `--flavor` value.
  ///
  /// An absent or unrecognised [name] resolves to [dev]. That is the safe
  /// direction to guess: a build made without the flag is a local one, and
  /// silently presenting it as production is the failure that would matter.
  static AppFlavor fromName(String? name) {
    return switch (name?.trim().toLowerCase()) {
      'prod' => AppFlavor.prod,
      _ => AppFlavor.dev,
    };
  }

  /// Whether this build should identify itself as a development build.
  bool get isDev => this == AppFlavor.dev;
}
