import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'core/di/injector.dart';
import 'core/error/app_failure.dart';
import 'core/error/app_failure_l10n.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/app_error_view.dart';
import 'l10n/gen/app_localizations.dart';

/// Starts the Office Drinks Manager application.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Date formatting for non-English locales needs its symbol data loaded before
  // any DateFormat is constructed.
  await initializeDateFormatting();

  runApp(const AppBootstrap());
}

/// Prepares the object graph before the application itself is shown.
///
/// Opening the ObjectBox store and creating the image directory can both fail —
/// a full disk, or a corrupt database. Rather than crashing into a black
/// screen, a failure is rendered as an explanation with a retry button.
class AppBootstrap extends StatefulWidget {
  /// Creates the bootstrapper.
  const AppBootstrap({super.key});

  @override
  State<AppBootstrap> createState() => _AppBootstrapState();
}

class _AppBootstrapState extends State<AppBootstrap> {
  late Future<GoRouter> _bootstrap;

  @override
  void initState() {
    super.initState();
    _bootstrap = _start();
  }

  Future<GoRouter> _start() async {
    // Registrations from a previous, failed attempt are cleared first so a
    // retry never trips over an already-registered singleton.
    await resetDependencies();
    await configureDependencies();
    return AppRouter.create();
  }

  void _retry() {
    setState(() => _bootstrap = _start());
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<GoRouter>(
      future: _bootstrap,
      builder: (context, snapshot) {
        switch (snapshot.connectionState) {
          case ConnectionState.done:
            final error = snapshot.error;
            if (error != null) {
              return _StartupErrorApp(
                failure: AppFailure.from(error),
                onRetry: _retry,
              );
            }
            return _OfficeDrinksApp(router: snapshot.requireData);
          case ConnectionState.none:
          case ConnectionState.waiting:
          case ConnectionState.active:
            return const _StartupSplash();
        }
      },
    );
  }
}

/// The application once its dependencies are ready.
class _OfficeDrinksApp extends StatelessWidget {
  const _OfficeDrinksApp({required this.router});

  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    );
  }
}

/// Neutral screen shown while the store is being opened.
class _StartupSplash extends StatelessWidget {
  const _StartupSplash();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(body: Center(child: CircularProgressIndicator())),
    );
  }
}

/// Screen shown when the application could not start at all.
class _StartupErrorApp extends StatelessWidget {
  const _StartupErrorApp({required this.failure, required this.onRetry});

  final AppFailure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) {
          final l10n = AppLocalizations.of(context);
          return Scaffold(
            body: AppErrorView(
              title: failure.title(l10n) ?? l10n.errorDatabaseTitle,
              message: failure.describe(l10n),
              icon: Icons.storage_outlined,
              onRetry: onRetry,
            ),
          );
        },
      ),
    );
  }
}
