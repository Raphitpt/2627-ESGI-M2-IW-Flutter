import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  bool _scanned = false;
  final MobileScannerController controller = MobileScannerController(
    formats: [BarcodeFormat.ean13],
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Scanner')),
      body: MobileScanner(
        controller: controller,
        onDetect: (result) {
          if (!_scanned && result.barcodes.isNotEmpty) {
            _scanned = true;
            Navigator.pop(context, result.barcodes.first.rawValue);
          }
        },
      ),
    );
  }
}
