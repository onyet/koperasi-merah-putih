// ignore_for_file: deprecated_member_use, unnecessary_const

import 'package:flutter/material.dart';

class RulesScreen extends StatelessWidget {
  static const routeName = '/rules';

  const RulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Aturan Koperasi'),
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
                  Icon(Icons.gavel, color: theme.colorScheme.primary, size: 32),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Anggaran Dasar & Anggaran Rumah Tangga',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Koperasi Merah Putih',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _buildRuleSection(
              title: '1. Prinsip Koperasi',
              content: 'Koperasi Merah Putih beroperasi berdasarkan prinsip-prinsip koperasi yang telah ditetapkan oleh Undang-Undang Republik Indonesia Nomor 25 Tahun 1992 tentang Perkoperasian.',
              icon: Icons.account_balance,
            ),

            _buildRuleSection(
              title: '2. Keanggotaan',
              content: 'Keanggotaan koperasi terbuka untuk semua warga negara Indonesia yang telah berusia minimal 17 tahun dan memiliki kemampuan untuk memenuhi kewajiban sebagai anggota.',
              icon: Icons.people,
            ),

            _buildRuleSection(
              title: '3. Simpanan Pokok & Wajib',
              content: 'Setiap anggota wajib membayar simpanan pokok dan simpanan wajib sesuai dengan ketentuan yang berlaku. Simpanan pokok bersifat tidak dapat diambil kembali selama menjadi anggota.',
              icon: Icons.savings,
            ),

            _buildRuleSection(
              title: '4. Hak & Kewajiban Anggota',
              content: 'Anggota memiliki hak untuk menggunakan jasa koperasi, mendapatkan bagian SHU, dan berpartisipasi dalam pengambilan keputusan. Anggota berkewajiban mematuhi AD/ART dan membayar kewajiban finansial.',
              icon: Icons.assignment,
            ),

            _buildRuleSection(
              title: '5. Pinjaman & Simpan Pinjam',
              content: 'Pinjaman dapat diberikan kepada anggota dengan persyaratan tertentu. Besaran pinjaman maksimal 3x dari simpanan yang dimiliki, dengan jaminan yang sesuai.',
              icon: Icons.account_balance_wallet,
            ),

            _buildRuleSection(
              title: '6. Sisa Hasil Usaha (SHU)',
              content: 'SHU dibagikan kepada anggota berdasarkan jasa yang diberikan oleh anggota kepada koperasi. Pembagian SHU dilakukan setiap tahun buku.',
              icon: Icons.trending_up,
            ),

            _buildRuleSection(
              title: '7. Pengelolaan Risiko',
              content: 'Koperasi menerapkan prinsip kehati-hatian dalam pengelolaan keuangan dan menerapkan sistem pengendalian internal untuk meminimalkan risiko operasional.',
              icon: Icons.security,
            ),

            _buildRuleSection(
              title: '8. Pengawasan & Akuntabilitas',
              content: 'Pengelolaan koperasi diawasi oleh pengurus, pengawas, dan rapat anggota. Laporan keuangan diaudit secara berkala oleh auditor independen.',
              icon: Icons.visibility,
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
                  Icon(Icons.info_outline, color: Colors.amber),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Aturan lengkap dapat diunduh atau diminta salinannya di kantor koperasi. Perubahan aturan hanya dapat dilakukan melalui rapat anggota tahunan.',
                      style: const TextStyle(color: Colors.amber, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Fitur unduh AD/ART akan segera hadir')),
                  );
                },
                icon: const Icon(Icons.download),
                label: const Text('Unduh AD/ART Lengkap'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: BorderSide(color: theme.colorScheme.primary),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRuleSection({
    required String title,
    required String content,
    required IconData icon,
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.grey),
          ),
          const SizedBox(width: 16),
          Expanded(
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
                const SizedBox(height: 8),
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
          ),
        ],
      ),
    );
  }
}