// ignore_for_file: use_build_context_synchronously

import 'dart:async';

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../widgets/primary_button.dart';

class RegisterScreen extends StatefulWidget {
  static const routeName = '/register';
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nikController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  bool _isScanning = false;
  bool _scanned = false;
  int _step = 1; // 1 = scan, 2 = review

  final ImagePicker _picker = ImagePicker();
  XFile? _pickedImage;

  void _removeImage() {
    setState(() {
      _pickedImage = null;
      _scanned = false;
      _isScanning = false;
      _step = 1;

      // Clear the OCR-populated fields as well
      _nikController.clear();
      _nameController.clear();
      _dobController.clear();
      _addressController.clear();
    });

    // Give user feedback
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Foto dihapus dan data KTP dibersihkan')));
  }

  @override
  void dispose() {
    _nikController.dispose();
    _nameController.dispose();
    _dobController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _simulateScan() async {
    // If an image is picked, we simulate OCR from that image
    setState(() {
      _isScanning = true;
    });

    await Future.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;

    // Mocked OCR result (in a real app use ML or backend OCR)
    setState(() {
      _nikController.text = '3201234567890001';
      _nameController.text = 'Budi Santoso';
      _dobController.text = '12 Agustus 1985';
      _addressController.text = 'Jl. Melati No.45, Desa Sukamaju, Bogor';
      _isScanning = false;
      _scanned = true;
      _step = 2; // move to review step after detection
    });

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('KTP berhasil dipindai dan data terisi')),
    );
  }

  Future<void> _pickImage(ImageSource src) async {
    try {
      final XFile? file = await _picker.pickImage(
        source: src,
        imageQuality: 80,
        maxWidth: 1200,
      );
      if (file == null) return;
      setState(() {
        _pickedImage = file;
      });

      // After picking, simulate OCR from the picked image
      await _simulateScan();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal memilih gambar: $e')));
    }
  }

  void _submit() {
    // For prototype we just show dialog and navigate to home after confirming
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Kirim Pendaftaran'),
        content: const Text(
          'Pendaftaran telah dikirim. Silakan konfirmasi ke admin koperasi untuk pembayaran iuran pokok Rp 100.000.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tutup'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushReplacementNamed('/login');
            },
            child: const Text('Selesai'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(title: const Text('Daftar Anggota')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Scan card: STEP 1 (pick image) and STEP 2 (review + remove)
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: _step == 1
                    ? // STEP 1: pick image
                      Container(
                        key: const ValueKey(1),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(10),
                              blurRadius: 18,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            if (_isScanning) ...[
                              const SizedBox(height: 8),
                              const CircularProgressIndicator(),
                              const SizedBox(height: 12),
                              const Text('Mendeteksi KTP...'),
                            ] else ...[
                              Icon(
                                _scanned
                                    ? Icons.check_circle
                                    : Icons.photo_camera,
                                size: 46,
                                color: _scanned ? Colors.green : primary,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _scanned
                                    ? 'KTP terupload'
                                    : 'Ambil foto atau pilih dari galeri',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: _scanned ? Colors.green : primary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Pastikan KTP berada di dalam bingkai dan terlihat jelas',
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  OutlinedButton.icon(
                                    onPressed: _isScanning
                                        ? null
                                        : () => _pickImage(ImageSource.camera),
                                    icon: const Icon(Icons.camera_alt),
                                    label: const Text('Ambil Foto'),
                                  ),
                                  const SizedBox(width: 12),
                                  OutlinedButton.icon(
                                    onPressed: _isScanning
                                        ? null
                                        : () => _pickImage(ImageSource.gallery),
                                    icon: const Icon(Icons.photo),
                                    label: const Text('Pilih dari Galeri'),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      )
                    : // STEP 2: review
                      Container(
                        key: const ValueKey(2),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(10),
                              blurRadius: 18,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: _pickedImage != null
                                      ? Image.file(
                                          File(_pickedImage!.path),
                                          width: double.infinity,
                                          height: 220,
                                          fit: BoxFit.cover,
                                        )
                                      : Container(
                                          height: 220,
                                          color: Colors.grey.shade100,
                                          child: const Center(
                                            child: Icon(Icons.image, size: 48),
                                          ),
                                        ),
                                ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: Row(
                                    children: [
                                      // Change / re-take
                                      IconButton(
                                        onPressed: () =>
                                            _pickImage(ImageSource.camera),
                                        icon: const Icon(
                                          Icons.camera_alt,
                                          color: Colors.white,
                                        ),
                                        tooltip: 'Ambil ulang',
                                      ),
                                      // Remove
                                      IconButton(
                                        onPressed: () async {
                                          final ok = await showDialog<bool>(
                                            context: context,
                                            builder: (_) => AlertDialog(
                                              title: const Text('Hapus Foto'),
                                              content: const Text(
                                                'Anda yakin ingin menghapus foto KTP?',
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () => Navigator.of(
                                                    context,
                                                  ).pop(false),
                                                  child: const Text('Batal'),
                                                ),
                                                TextButton(
                                                  onPressed: () => Navigator.of(
                                                    context,
                                                  ).pop(true),
                                                  child: const Text('Hapus'),
                                                ),
                                              ],
                                            ),
                                          );
                                          if (ok == true) _removeImage();
                                        },
                                        icon: const Icon(
                                          Icons.delete,
                                          color: Colors.white,
                                        ),
                                        tooltip: 'Hapus foto',
                                      ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  bottom: 8,
                                  left: 8,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withAlpha(200),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.check_circle,
                                          color: Colors.green,
                                          size: 18,
                                        ),
                                        const SizedBox(width: 8),
                                        const Text(
                                          'Berhasil terdeteksi',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Preview KTP dan data telah terisi',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: primary,
                              ),
                            ),
                          ],
                        ),
                      ),
              ),

              const SizedBox(height: 16),

              // Form fields (prefilled when scanned)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(8),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: _nikController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'NIK',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: 'Nama Lengkap',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _dobController,
                      decoration: InputDecoration(
                        labelText: 'Tanggal Lahir',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _addressController,
                      minLines: 2,
                      maxLines: 4,
                      decoration: InputDecoration(
                        labelText: 'Alamat Sesuai KTP',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Card(
                color: Colors.yellow[50],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.info, color: Colors.orange),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Konfirmasi & Pembayaran',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'Setelah pendaftaran, silakan konfirmasi ke admin koperasi untuk pembayaran iuran pokok sebesar Rp 100.000 agar keanggotaan dapat diproses.',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              PrimaryButton(label: 'Kirim Pendaftaran', onPressed: _submit),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Batal'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
