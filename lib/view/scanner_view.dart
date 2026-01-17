import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerView extends StatefulWidget {
  const ScannerView({super.key});

  @override
  State<ScannerView> createState() => _ScannerViewState();
}

class _ScannerViewState extends State<ScannerView> {
  MobileScannerController controllerScanner = MobileScannerController();

  @override
  void dispose() {
    controllerScanner.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Center(
            child: Container(
              width: 250,
              height: 250,
              child: MobileScanner(
                controller: controllerScanner,
                onDetect: (result) {
                  print(result.barcodes.first.rawValue);
                },
              ),
            ),
          ),
      ),
    );
  }
}