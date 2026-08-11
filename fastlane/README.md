fastlane documentation
----

# Installation

Make sure you have the latest version of the Xcode command line tools installed:

```sh
xcode-select --install
```

For _fastlane_ installation instructions, see [Installing _fastlane_](https://docs.fastlane.tools/#installing-fastlane)

# Available Actions

### doctor

```sh
[bundle exec] fastlane doctor
```

Report what is configured, without building or uploading anything

----


## iOS

### ios beta

```sh
[bundle exec] fastlane ios beta
```

Build the prod flavor and upload it to TestFlight

Options: build_number (default: one past the latest on TestFlight), changelog

----


## Android

### android beta

```sh
[bundle exec] fastlane android beta
```

Build the prod flavor and ship it to Firebase App Distribution

Options: build_number (default: pubspec, or $BUILD_NUMBER), release_notes

----

This README.md is auto-generated and will be re-generated every time [_fastlane_](https://fastlane.tools) is run.

More information about _fastlane_ can be found on [fastlane.tools](https://fastlane.tools).

The documentation of _fastlane_ can be found on [docs.fastlane.tools](https://docs.fastlane.tools).
