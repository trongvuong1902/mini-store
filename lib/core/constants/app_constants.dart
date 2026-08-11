/// Application-wide constants that are not tied to a single feature.
library;

/// Quantity below which a product is flagged as low on stock in the UI.
///
/// A product with `quantity < kLowStockThreshold` renders a "Low stock" badge.
const int kLowStockThreshold = 5;

/// Number of units removed from stock by a single tap on the sell button.
const int kDefaultSellQuantity = 1;

/// Name of the directory (inside the application documents directory) that
/// holds the locally stored product photos.
const String kProductImagesDirectoryName = 'product_images';

/// Name of the directory (inside the application documents directory) that
/// holds the ObjectBox store.
const String kObjectBoxDirectoryName = 'objectbox';

/// Maximum width, in pixels, that a captured product photo is downscaled to.
///
/// Product photos are only ever shown as thumbnails or in a small preview, so
/// storing full-resolution camera output would waste a lot of disk space.
const double kProductImageMaxWidth = 1024;

/// JPEG quality used when persisting a product photo.
const int kProductImageQuality = 85;
