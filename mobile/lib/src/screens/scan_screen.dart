// ignore_for_file: deprecated_member_use, await_only_futures

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QrScanScreen extends StatefulWidget {
  static const routeName = '/scan';
  const QrScanScreen({super.key});

  @override
  State<QrScanScreen> createState() => _QrScanScreenState();
}

class _QrScanScreenState extends State<QrScanScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scanAnim;



  void _enterCodeManually() async {
    final code = await showDialog<String>(
      context: context,
      builder: (context) {
        final controller = TextEditingController();
        return AlertDialog(
          title: const Text('Masukkan Kode'),
          content: TextField(controller: controller, decoration: const InputDecoration(hintText: 'Kode pembayaran / QR')), 
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Batal')),
            ElevatedButton(onPressed: () => Navigator.of(context).pop(controller.text.trim()), child: const Text('Lanjut'))
          ],
        );
      },
    );

    if (code != null && code.isNotEmpty) {
      _showPaymentSheet(code);
    }
  }

  Future<void> _showPaymentSheet(String code) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Konfirmasi Pembayaran', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Text('Kode: $code', style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: OutlinedButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Batal'))),
                    const SizedBox(width: 12),
                    Expanded(child: ElevatedButton(onPressed: () {
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pembayaran berhasil (placeholder)')));
                    }, child: const Text('Bayar'))),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  MobileScannerController? _scannerController;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
    _scanAnim = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _scannerController = MobileScannerController(detectionSpeed: DetectionSpeed.noDuplicates);
  }

  @override
  void dispose() {
    _scannerController?.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Bayar / Scan QR'), elevation: 1),
      body: Column(
        children: [
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFFFF7ED), Color(0xFFF0F9EB)]),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                    Text('Arahkan kamera ke QR untuk membayar', style: TextStyle(fontWeight: FontWeight.w700)),
                    SizedBox(height: 6),
                    Text('Pastikan QR jelas dan tidak buram', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ]),
                  Icon(Icons.qr_code, color: theme.colorScheme.primary, size: 36),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Scanner preview (live)
          Expanded(
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 320,
                    height: 320,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey.shade300, width: 2)),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: MobileScanner(
                        controller: _scannerController,
                        fit: BoxFit.cover,
                        onDetect: (capture) async {
                          if (capture.barcodes.isEmpty) return;
                          final barcode = capture.barcodes.first;
                          final value = barcode.rawValue ?? '';
                          if (value.isEmpty) return;
                          if (_isProcessing) return;
                          _isProcessing = true;
                          await _showPaymentSheet(value);
                          _isProcessing = false;
                        },
                      ),
                    ),
                  ),

                  // scanning line (same animation)
                  Positioned(
                    top: 40,
                    left: 0,
                    right: 0,
                    child: AnimatedBuilder(
                      animation: _scanAnim,
                      builder: (context, child) {
                        final y = 40 + (240 * _scanAnim.value);
                        return Transform.translate(
                          offset: Offset(0, y - 40),
                          child: Container(margin: const EdgeInsets.symmetric(horizontal: 24), height: 2, color: theme.colorScheme.primary.withOpacity(0.9)),
                        );
                      },
                    ),
                  ),

                  // corner markers
                  Positioned(top: 12, left: 12, child: _cornerMarker()),
                  Positioned(top: 12, right: 12, child: _cornerMarker()),
                  Positioned(bottom: 12, left: 12, child: _cornerMarker()),
                  Positioned(bottom: 12, right: 12, child: _cornerMarker()),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _enterCodeManually,
                      icon: const Icon(Icons.keyboard),
                      label: const Text('Masukkan Kode'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pushNamed('/history'),
                    child: const Icon(Icons.history),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cornerMarker() => Container(width: 22, height: 22, decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade400, width: 2), borderRadius: BorderRadius.circular(6)));
}