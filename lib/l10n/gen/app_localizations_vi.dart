// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Quản lý đồ uống văn phòng';

  @override
  String get productsTitle => 'Sản phẩm';

  @override
  String get saleHistoryTitle => 'Lịch sử bán hàng';

  @override
  String get dashboardTotalProducts => 'Sản phẩm';

  @override
  String get dashboardInventoryValue => 'Giá trị tồn kho';

  @override
  String get dashboardPotentialRevenue => 'Doanh thu dự kiến';

  @override
  String get dashboardPotentialProfit => 'Lợi nhuận dự kiến';

  @override
  String get searchHint => 'Tìm theo tên hoặc mã vạch';

  @override
  String get searchClear => 'Xóa tìm kiếm';

  @override
  String get emptyProductsTitle => 'Chưa có sản phẩm';

  @override
  String get emptyProductsMessage =>
      'Nhấn Thêm sản phẩm để quét mã vạch và thêm sản phẩm đầu tiên.';

  @override
  String get emptySearchTitle => 'Không có kết quả';

  @override
  String emptySearchMessage(String query) {
    return 'Không có sản phẩm nào khớp với “$query”.';
  }

  @override
  String get emptySalesTitle => 'Chưa có giao dịch';

  @override
  String get emptySalesMessage =>
      'Mỗi lần bán sản phẩm sẽ được ghi lại tại đây.';

  @override
  String get labelBarcode => 'Mã vạch';

  @override
  String get labelName => 'Tên sản phẩm';

  @override
  String get labelBuyPrice => 'Giá nhập';

  @override
  String get labelSellPrice => 'Giá bán';

  @override
  String get labelNotPriced => 'Chưa có giá';

  @override
  String get actionSetPrice => 'Đặt giá';

  @override
  String get dialogSetPriceTitle => 'Đặt giá bán';

  @override
  String dashboardUnpriced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sản phẩm chưa có giá',
    );
    return '$_temp0';
  }

  @override
  String get labelQuantity => 'Số lượng';

  @override
  String get labelProfit => 'Lợi nhuận';

  @override
  String get labelQuantityShort => 'SL';

  @override
  String get labelNoBarcode => 'Không có mã vạch';

  @override
  String get labelInStock => 'Tồn kho';

  @override
  String get labelMarkupPercent => 'Tỷ lệ lãi';

  @override
  String get labelInputDate => 'Ngày nhập';

  @override
  String get labelAverageCost => 'Giá vốn trung bình';

  @override
  String get sectionBatches => 'Lô hàng';

  @override
  String get badgeLowStock => 'Sắp hết hàng';

  @override
  String get badgeOutOfStock => 'Hết hàng';

  @override
  String badgeBatchCount(int count) {
    return '$count lô';
  }

  @override
  String get actionSell => 'Bán';

  @override
  String get actionUndo => 'Hoàn tác';

  @override
  String get actionAddProduct => 'Thêm sản phẩm';

  @override
  String get actionAddBatch => 'Thêm lô';

  @override
  String get actionEditBatch => 'Sửa lô';

  @override
  String get actionAddScannedProduct => 'Thêm sản phẩm này';

  @override
  String get actionDecreaseQuantity => 'Giảm số lượng';

  @override
  String get actionIncreaseQuantity => 'Tăng số lượng';

  @override
  String get actionEditProduct => 'Sửa sản phẩm';

  @override
  String get actionSave => 'Lưu';

  @override
  String get actionCancel => 'Hủy';

  @override
  String get actionDelete => 'Xóa';

  @override
  String get actionRetry => 'Thử lại';

  @override
  String get actionClose => 'Đóng';

  @override
  String get actionOk => 'Đồng ý';

  @override
  String get actionScanBarcode => 'Quét mã vạch';

  @override
  String get actionRescan => 'Quét lại';

  @override
  String get actionEnterManually => 'Nhập không cần quét';

  @override
  String get actionOpenExisting => 'Mở sản phẩm đã có';

  @override
  String get actionTakePhoto => 'Chụp ảnh';

  @override
  String get actionChooseFromGallery => 'Chọn từ thư viện';

  @override
  String get actionRemovePhoto => 'Xóa ảnh';

  @override
  String get actionAddPhoto => 'Thêm ảnh';

  @override
  String get actionChangePhoto => 'Đổi ảnh';

  @override
  String get actionViewSaleHistory => 'Lịch sử bán hàng';

  @override
  String get sheetPhotoSourceTitle => 'Ảnh sản phẩm';

  @override
  String dialogSellTitle(String name) {
    return 'Bán $name';
  }

  @override
  String get dialogSellListPrice => 'Giá niêm yết';

  @override
  String get dialogSellUnitPrice => 'Giá mỗi sản phẩm';

  @override
  String get dialogSellChooseBatch => 'Chọn lô hàng';

  @override
  String get formExistingBatches => 'Đã có trong kho';

  @override
  String batchSummary(String date, String price, int quantity) {
    return '$date · nhập $price · SL $quantity';
  }

  @override
  String get dialogSellTotal => 'Tổng';

  @override
  String get dialogUndoTitle => 'Hoàn tác giao dịch này?';

  @override
  String dialogUndoMessage(int quantity, String name) {
    return '$quantity × “$name” sẽ được trả lại kho và giao dịch bị xóa khỏi lịch sử.';
  }

  @override
  String get dialogDeleteBatchTitle => 'Xoá lô này?';

  @override
  String dialogDeleteBatchMessage(int quantity, String date) {
    return '$quantity sản phẩm nhập ngày $date sẽ bị xoá.';
  }

  @override
  String get dialogDeleteTitle => 'Xóa sản phẩm?';

  @override
  String dialogDeleteMessage(String name) {
    return '“$name” sẽ bị xóa khỏi kho. Lịch sử bán hàng vẫn được giữ lại.';
  }

  @override
  String get validationNameRequired => 'Vui lòng nhập tên sản phẩm.';

  @override
  String get validationNumberInvalid => 'Vui lòng nhập số hợp lệ.';

  @override
  String get validationBuyPricePositive => 'Giá nhập phải lớn hơn 0.';

  @override
  String get validationSellPriceGreaterThanBuy =>
      'Giá bán phải lớn hơn giá nhập.';

  @override
  String get validationQuantityNonNegative => 'Số lượng không được âm.';

  @override
  String get validationMarkupPositive => 'Tỷ lệ lãi phải lớn hơn 0.';

  @override
  String get snackProductSaved => 'Đã lưu sản phẩm.';

  @override
  String snackProductDeleted(String name) {
    return 'Đã xóa “$name”.';
  }

  @override
  String snackSaleRecorded(int quantity, String name) {
    return 'Đã bán $quantity × $name.';
  }

  @override
  String snackBarcodeExists(String name) {
    return '“$name” đã dùng mã vạch này.';
  }

  @override
  String snackSaleUndone(String name) {
    return 'Đã hoàn tác giao dịch $name.';
  }

  @override
  String get errorDatabaseTitle => 'Không mở được cơ sở dữ liệu';

  @override
  String get errorDatabaseMessage =>
      'Không thể mở cơ sở dữ liệu cục bộ. Hãy giải phóng bớt dung lượng và thử lại.';

  @override
  String get errorGeneric => 'Đã có lỗi xảy ra. Vui lòng thử lại.';

  @override
  String get errorOutOfStock => 'Sản phẩm này đã hết hàng.';

  @override
  String get errorNotPriced => 'Hãy đặt giá bán trước khi bán sản phẩm này.';

  @override
  String get errorProductNotFound => 'Sản phẩm này không còn tồn tại.';

  @override
  String get errorBatchNotFound => 'Lô hàng này không còn tồn tại.';

  @override
  String get errorLastBatch => 'Sản phẩm phải có ít nhất một lô.';

  @override
  String get errorCameraPermissionTitle => 'Cần quyền truy cập camera';

  @override
  String get errorCameraPermissionMessage =>
      'Hãy cấp quyền camera trong cài đặt thiết bị để quét mã vạch và chụp ảnh sản phẩm.';

  @override
  String get errorPhotoPermissionTitle => 'Cần quyền truy cập ảnh';

  @override
  String get errorPhotoPermissionMessage =>
      'Hãy cấp quyền truy cập thư viện ảnh trong cài đặt thiết bị để chọn ảnh sản phẩm.';

  @override
  String get errorScannerUnsupportedTitle => 'Không quét được';

  @override
  String get errorScannerUnsupportedMessage =>
      'Thiết bị này không hỗ trợ quét mã vạch. Bạn vẫn có thể nhập mã bằng tay.';

  @override
  String get errorCameraUnavailable => 'Camera hiện không khả dụng.';

  @override
  String get errorImagePickerBusy => 'Đang có một yêu cầu chọn ảnh khác.';

  @override
  String get errorImageSaveFailed => 'Không lưu được ảnh.';

  @override
  String get scannerHint => 'Hướng camera vào mã vạch của sản phẩm.';

  @override
  String get scannerToggleTorch => 'Bật/tắt đèn pin';

  @override
  String get scannerSwitchCamera => 'Đổi camera';

  @override
  String saleQuantityAndUnitPrice(int quantity, String price) {
    return '$quantity × $price';
  }
}
