import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../core/widgets/app_error_view.dart';
import '../../../../l10n/gen/app_localizations.dart';

/// Full-screen barcode scanner.
///
/// Pops with:
///
/// * the scanned code when a barcode is recognised;
/// * an empty string when the user chooses to continue without scanning;
/// * `null` when the user backs out.
///
/// Camera permission is requested by `mobile_scanner` itself. A refusal arrives
/// as a [MobileScannerException] and is rendered as an explanation with a retry
/// button rather than a crash or a black screen.
class BarcodeScannerPage extends StatefulWidget {
  /// Creates the scanner page.
  const BarcodeScannerPage({this.allowManualEntry = true, super.key});

  /// Whether to offer the "enter without scanning" escape hatch.
  ///
  /// True for the add-product flow, where a product may legitimately have no
  /// barcode. False when scanning to search, where there is nothing to enter
  /// by hand — the text field above the list already covers that.
  final bool allowManualEntry;

  @override
  State<BarcodeScannerPage> createState() => _BarcodeScannerPageState();
}

class _BarcodeScannerPageState extends State<BarcodeScannerPage> {
  late MobileScannerController _controller;

  /// Guards against the detector firing again while the page is popping.
  bool _isHandlingResult = false;

  @override
  void initState() {
    super.initState();
    _controller = _createController();
  }

  MobileScannerController _createController() => MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    formats: const [
      BarcodeFormat.ean13,
      BarcodeFormat.ean8,
      BarcodeFormat.upcA,
      BarcodeFormat.upcE,
      BarcodeFormat.code128,
      BarcodeFormat.code39,
      BarcodeFormat.qrCode,
    ],
  );

  @override
  void dispose() {
    unawaited(_controller.dispose());
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_isHandlingResult) return;

    for (final barcode in capture.barcodes) {
      final value = barcode.rawValue?.trim();
      if (value != null && value.isNotEmpty) {
        _isHandlingResult = true;
        Navigator.of(context).pop(value);
        return;
      }
    }
  }

  Future<void> _retry() async {
    final previous = _controller;
    setState(() => _controller = _createController());
    await previous.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.actionScanBarcode),
        actions: [
          ValueListenableBuilder<MobileScannerState>(
            valueListenable: _controller,
            builder: (context, state, child) {
              if (!state.isInitialized || !state.isRunning) {
                return const SizedBox.shrink();
              }
              return Row(
                children: [
                  IconButton(
                    tooltip: l10n.scannerToggleTorch,
                    onPressed: () => unawaited(_controller.toggleTorch()),
                    icon: Icon(
                      state.torchState == TorchState.on
                          ? Icons.flash_on
                          : Icons.flash_off,
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.scannerSwitchCamera,
                    onPressed: () => unawaited(_controller.switchCamera()),
                    icon: const Icon(Icons.cameraswitch_outlined),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: MobileScanner(
        controller: _controller,
        onDetect: _onDetect,
        errorBuilder: (context, error) =>
            _ScannerErrorView(error: error, onRetry: () => unawaited(_retry())),
        overlayBuilder: (context, constraints) =>
            _ScannerOverlay(hint: l10n.scannerHint),
      ),
      bottomNavigationBar: widget.allowManualEntry
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pop(''),
                  icon: const Icon(Icons.edit_outlined),
                  label: Text(l10n.actionEnterManually),
                ),
              ),
            )
          : null,
    );
  }
}

/// Explains why the camera preview is not showing and offers a retry.
class _ScannerErrorView extends StatelessWidget {
  const _ScannerErrorView({required this.error, required this.onRetry});

  final MobileScannerException error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final (title, message, icon) = switch (error.errorCode) {
      MobileScannerErrorCode.permissionDenied => (
        l10n.errorCameraPermissionTitle,
        l10n.errorCameraPermissionMessage,
        Icons.no_photography_outlined,
      ),
      MobileScannerErrorCode.unsupported => (
        l10n.errorScannerUnsupportedTitle,
        l10n.errorScannerUnsupportedMessage,
        Icons.videocam_off_outlined,
      ),
      _ => (
        l10n.errorScannerUnsupportedTitle,
        l10n.errorCameraUnavailable,
        Icons.videocam_off_outlined,
      ),
    };

    return ColoredBox(
      color: Theme.of(context).colorScheme.surface,
      child: AppErrorView(
        title: title,
        message: message,
        icon: icon,
        // Retrying a denied permission is pointless until the user changes it
        // in the system settings, but the camera may simply have been busy.
        onRetry: error.errorCode == MobileScannerErrorCode.unsupported
            ? null
            : onRetry,
      ),
    );
  }
}

/// Framing guide and hint drawn over the camera preview.
class _ScannerOverlay extends StatelessWidget {
  const _ScannerOverlay({required this.hint});

  final String hint;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 260,
            height: 160,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white70, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 32),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              hint,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
