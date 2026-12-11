import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../controllers/delivery_controller.dart';
import '../../styles/app_text.dart';
import '../../styles/app_toast.dart';
import 'widgets/delivery_scan_sheet.dart';

class QrScannerScreen extends ConsumerStatefulWidget {
  const QrScannerScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends ConsumerState<QrScannerScreen> {
  late final MobileScannerController? controller;
  late final StreamSubscription<BarcodeCapture>? _subscription;
  @override
  void initState() {
    controller = MobileScannerController(autoZoom: true);

    // Start listening to the barcode events.
    _subscription = controller?.barcodes.listen(_handleBarcode);

    super.initState();
  }

  @override
  void dispose() {
    controller?.dispose();
    _subscription?.cancel();
    super.dispose();
  }

  Future<void> _handleBarcode(BarcodeCapture capture) async {
    unawaited(controller?.pause());
    final itsId = capture.barcodes.first.rawValue;

    final deliveries = ref.watch(deliveryControllerProvider).value;
    final scannedDelivery = deliveries?.firstWhereOrNull((element) => element.hofIts == itsId);

    if (scannedDelivery != null) {
      await showDeliveryScanBottomSheet(context, scannedDelivery);
      await controller?.start();
    } else {
      AppToast.showErrorToast(context: context, title: 'Invalid Scan');

      await controller?.pause();
      Future.delayed(const Duration(seconds: 2), () {
        controller?.start();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('QR Scanner', style: AppTextStyles.h3),
        centerTitle: true,
        leading: IconButton(onPressed: () => context.pop(), icon: const Icon(Icons.chevron_left)),
      ),
      body: MobileScanner(controller: controller, onDetect: (result) {}),
    );
  }
}
