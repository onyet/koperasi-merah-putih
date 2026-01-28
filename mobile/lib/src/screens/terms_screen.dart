// ignore_for_file: deprecated_member_use, unnecessary_const

import 'package:flutter/material.dart';

class TermsScreen extends StatelessWidget {
  static const routeName = '/terms';

  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Syarat & Ketentuan'),
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.colorScheme.primary.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.description, color: theme.colorScheme.primary, size: 32),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Syarat & Ketentuan',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Aplikasi Koperasi Merah Putih',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),
            Text(
              'Versi 1.0 - Terakhir diupdate: ${DateTime.now().toString().split(' ')[0]}',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),

            const SizedBox(height: 24),

            _buildTermsSection(
              title: '1. Penerimaan Syarat',
              content: 'Dengan mengakses dan menggunakan aplikasi Koperasi Merah Putih, Anda menyetujui dan terikat oleh syarat dan ketentuan yang tercantum di sini. Jika Anda tidak setuju dengan syarat ini, mohon untuk tidak menggunakan aplikasi ini.',
            ),

            _buildTermsSection(
              title: '2. Penggunaan Aplikasi',
              content: 'Aplikasi ini disediakan untuk anggota Koperasi Merah Putih yang telah terdaftar. Anda bertanggung jawab untuk menjaga kerahasiaan kredensial login Anda dan semua aktivitas yang terjadi di akun Anda.',
            ),

            _buildTermsSection(
              title: '3. Layanan Keuangan',
              content: 'Aplikasi ini menyediakan akses ke layanan keuangan koperasi. Semua transaksi yang dilakukan melalui aplikasi tunduk pada peraturan perundang-undangan yang berlaku dan kebijakan koperasi.',
            ),

            _buildTermsSection(
              title: '4. Keamanan Data',
              content: 'Kami berkomitmen untuk melindungi data pribadi Anda. Data Anda akan disimpan dengan aman dan hanya digunakan untuk keperluan operasional koperasi sesuai dengan kebijakan privasi kami.',
            ),

            _buildTermsSection(
              title: '5. Tanggung Jawab Pengguna',
              content: 'Anda bertanggung jawab atas keakuratan informasi yang Anda berikan. Anda setuju untuk tidak menggunakan aplikasi ini untuk aktivitas yang melanggar hukum atau merugikan koperasi.',
            ),

            _buildTermsSection(
              title: '6. Pembatasan Tanggung Jawab',
              content: 'Koperasi Merah Putih tidak bertanggung jawab atas kerugian yang timbul dari penggunaan aplikasi ini di luar kendali kami, termasuk gangguan teknis atau akses tidak sah.',
            ),

            _buildTermsSection(
              title: '7. Perubahan Syarat',
              content: 'Kami berhak mengubah syarat dan ketentuan ini kapan saja. Perubahan akan diberitahukan melalui aplikasi atau email. Penggunaan berkelanjutan berarti Anda menyetujui perubahan tersebut.',
            ),

            _buildTermsSection(
              title: '8. Hukum yang Berlaku',
              content: 'Syarat dan ketentuan ini diatur oleh hukum Republik Indonesia. Setiap perselisihan akan diselesaikan melalui pengadilan yang berwenang di Jakarta.',
            ),

            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: const Row(
                children: [
                  Icon(Icons.warning, color: Colors.amber),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Penting: Bacalah syarat dan ketentuan ini dengan seksama sebelum menggunakan aplikasi. Jika Anda memiliki pertanyaan, hubungi customer service kami.',
                      style: const TextStyle(color: Colors.amber, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _buildTermsSection(
              title: 'Kontak Kami',
              content: 'Jika Anda memiliki pertanyaan tentang syarat dan ketentuan ini, silakan hubungi:\n\nCustomer Service Koperasi Merah Putih\nEmail: cs@koperasimerahputih.id\nTelepon: +62 21 1234 5678\nWhatsApp: +62 812 3456 7890',
            ),

            const SizedBox(height: 32),

            Center(
              child: Column(
                children: [
                  Text(
                    'Terima kasih telah menggunakan aplikasi Koperasi Merah Putih',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '© 2024 Koperasi Merah Putih. All rights reserved.',
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTermsSection({
    required String title,
    required String content,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade100,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}