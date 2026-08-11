import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Release signing material, kept out of version control. See key.properties.example.
// Absent on a fresh clone and on CI machines that only build debug, which is why
// every use below is guarded rather than assumed.
val keystoreProperties = Properties().apply {
    val file = rootProject.file("key.properties")
    if (file.exists()) file.inputStream().use { load(it) }
}

android {
    namespace = "ink.tb.officedrinks"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "ink.tb.officedrinks"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // dev installs alongside prod with its own package name, so it gets its own
    // ObjectBox store and photo directory. Testing never touches real stock.
    flavorDimensions += "environment"

    // The launcher name comes from each flavor's own res/values/strings.xml
    // rather than resValue(), which AGP 9 disables by default.
    productFlavors {
        create("dev") {
            dimension = "environment"
            applicationIdSuffix = ".dev"
        }
        create("prod") {
            dimension = "environment"
        }
    }

    signingConfigs {
        // Only declared when key.properties is present. Declaring it
        // unconditionally would fail the configuration phase on a fresh clone,
        // because storeFile cannot be null.
        if (keystoreProperties.isNotEmpty()) {
            create("release") {
                storeFile = keystoreProperties.getProperty("storeFile")
                    ?.let { rootProject.file(it) }
                storePassword = keystoreProperties.getProperty("storePassword")
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            // Falls back to the debug key when key.properties is absent, so a
            // fresh clone can still `flutter run --release`. That fallback is
            // for local convenience only: the debug keystore lives in
            // ~/.android/ and differs per machine, so builds signed with it
            // cannot upgrade each other. The `android beta` fastlane lane
            // refuses to run without a real keystore for exactly that reason.
            signingConfig = signingConfigs.findByName("release")
                ?: signingConfigs.getByName("debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
