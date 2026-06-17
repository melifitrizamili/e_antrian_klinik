import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanKtpScreen extends StatefulWidget {
  const ScanKtpScreen({super.key});

  @override
  State<ScanKtpScreen> createState() => _ScanKtpScreenState();
}

class _ScanKtpScreenState extends State<ScanKtpScreen> {
  final MobileScannerController _scannerController = MobileScannerController();
  bool _isScanned = false;

  @override
  void dispose() {
    _scannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan KTP Pasien")),
      body: MobileScanner(
        controller: _scannerController,
        onDetect: (capture) {
          if (_isScanned) return;

          final List<Barcode> barcodes = capture.barcodes;
          if (barcodes.isNotEmpty) {
            final String? nik = barcodes.first.rawValue;

            if (nik != null && nik.length >= 10) {
              // Validasi sederhana NIK/Data KTP
              _isScanned = true;

              // KIRIM DATA KEMBALI KE DASHBOARD/PILIH POLI
              // Kita kirim dalam bentuk Map
              Navigator.pop(context, {
                'nik': nik,
                'nama': 'Pasien (NIK: ${nik.substring(0, 6)}***)',
              });
            }
          }
        },
      ),
    );
  }
}
