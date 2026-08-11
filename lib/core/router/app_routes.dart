/// Route paths and names used with `go_router`.
///
/// Centralised so navigation calls never spell a path out by hand.
abstract final class AppRoutes {
  /// Home screen: dashboard, search and the product list.
  static const String home = '/';

  /// Named route for [home].
  static const String homeName = 'home';

  /// Add-product form. Accepts an optional `barcode` query parameter.
  static const String productCreate = '/products/new';

  /// Named route for [productCreate].
  static const String productCreateName = 'product-create';

  /// Product detail: batches, average cost and pricing.
  static const String productDetail = '/products/:id';

  /// Named route for [productDetail].
  static const String productDetailName = 'product-detail';

  /// Edit-product form for the product given by the `id` path parameter.
  static const String productEdit = '/products/:id/edit';

  /// Named route for [productEdit].
  static const String productEditName = 'product-edit';

  /// Full-screen barcode scanner.
  static const String scanner = '/scan';

  /// Named route for [scanner].
  static const String scannerName = 'scanner';

  /// Sale history list.
  static const String saleHistory = '/sales';

  /// Named route for [saleHistory].
  static const String saleHistoryName = 'sale-history';

  /// Builds the scanner path.
  ///
  /// [allowManualEntry] controls the scanner's "enter without scanning"
  /// escape hatch: it belongs to the add-product flow, where a product may
  /// legitimately have no barcode, and is meaningless when scanning to search.
  static String scannerPath({bool allowManualEntry = true}) =>
      allowManualEntry ? scanner : '$scanner?manual=0';

  /// Builds the path of the add-product form, prefilled with [barcode].
  static String createWithBarcode(String barcode) {
    if (barcode.isEmpty) return productCreate;
    return '$productCreate?barcode=${Uri.encodeQueryComponent(barcode)}';
  }

  /// Builds the path of the edit form for the product identified by [id].
  static String editProduct(int id) => '/products/$id/edit';

  /// Builds the path of the detail screen for the product identified by [id].
  static String product(int id) => '/products/$id';
}
