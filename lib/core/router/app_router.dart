import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/products/presentation/pages/barcode_scanner_page.dart';
import '../../features/products/presentation/pages/product_detail_page.dart';
import '../../features/products/presentation/pages/product_form_page.dart';
import '../../features/products/presentation/pages/product_list_page.dart';
import '../../features/sales/presentation/pages/sale_history_page.dart';
import '../../l10n/gen/app_localizations.dart';
import '../widgets/app_error_view.dart';
import 'app_routes.dart';

/// Builds the application's `go_router` configuration.
///
/// The scanner is reached with `push` and pops a `String?`: the scanned code,
/// an empty string when the user opted out of scanning, or `null` when they
/// backed out. Callers decide what to do with it — see
/// `ProductListCubit.resolveScannedBarcode`.
abstract final class AppRouter {
  /// Creates the router.
  ///
  /// Called once, after dependency injection has been configured, because the
  /// screens resolve their cubits from the service locator as they are built.
  static GoRouter create() {
    return GoRouter(
      initialLocation: AppRoutes.home,
      routes: [
        GoRoute(
          path: AppRoutes.home,
          name: AppRoutes.homeName,
          builder: (context, state) => const ProductListPage(),
        ),
        GoRoute(
          path: AppRoutes.productCreate,
          name: AppRoutes.productCreateName,
          builder: (context, state) => ProductFormPage(
            initialBarcode: state.uri.queryParameters['barcode'],
          ),
        ),
        // Declared before the edit route: go_router matches in order, and
        // `/products/new` must not be read as a detail id.
        GoRoute(
          path: AppRoutes.productDetail,
          name: AppRoutes.productDetailName,
          builder: (context, state) => ProductDetailPage(
            productId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
          ),
        ),
        GoRoute(
          path: AppRoutes.productEdit,
          name: AppRoutes.productEditName,
          builder: (context, state) => ProductFormPage(
            productId: int.tryParse(state.pathParameters['id'] ?? ''),
          ),
        ),
        GoRoute(
          path: AppRoutes.scanner,
          name: AppRoutes.scannerName,
          builder: (context, state) => BarcodeScannerPage(
            allowManualEntry: state.uri.queryParameters['manual'] != '0',
          ),
        ),
        GoRoute(
          path: AppRoutes.saleHistory,
          name: AppRoutes.saleHistoryName,
          builder: (context, state) => const SaleHistoryPage(),
        ),
      ],
      errorBuilder: (context, state) {
        final l10n = AppLocalizations.of(context);
        return Scaffold(
          appBar: AppBar(),
          body: AppErrorView(
            title: l10n.errorGeneric,
            message: state.uri.toString(),
            icon: Icons.wrong_location_outlined,
            onRetry: () => context.go(AppRoutes.home),
          ),
        );
      },
    );
  }
}
