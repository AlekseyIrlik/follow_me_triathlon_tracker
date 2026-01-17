import 'package:flutter/material.dart';
import 'package:follow_me_app/view/scanner_view.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ScannerView(),
    );
  }
}
