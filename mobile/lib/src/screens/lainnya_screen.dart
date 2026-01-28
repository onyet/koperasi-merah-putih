// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class LainnyaScreen extends StatelessWidget {
  static const routeName = '/lainnya';

  const LainnyaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Layanan Lainnya'),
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
                  Icon(Icons.grid_view, color: theme.colorScheme.primary, size: 32),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Layanan Tambahan',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Berbagai layanan untuk memudahkan Anda',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _buildServiceSection(
              title: 'Layanan Keuangan',
              services: [
                _buildServiceItem(
                  icon: Icons.account_balance_wallet,
                  title: 'Transfer Antar Anggota',
                  subtitle: 'Transfer dana ke rekening anggota lain',
                  onTap: () => _showComingSoon(context, 'Transfer Antar Anggota'),
                ),
                _buildServiceItem(
                  icon: Icons.payment,
                  title: 'Pembayaran Tagihan',
                  subtitle: 'Bayar listrik, air, telepon, dan lainnya',
                  onTap: () => _showComingSoon(context, 'Pembayaran Tagihan'),
                ),
                _buildServiceItem(
                  icon: Icons.savings,
                  title: 'Deposito',
                  subtitle: 'Simpanan berjangka dengan bunga menarik',
                  onTap: () => _showComingSoon(context, 'Deposito'),
                ),
              ],
            ),

            const SizedBox(height: 16),

            _buildServiceSection(
              title: 'Layanan Non-Keuangan',
              services: [
                _buildServiceItem(
                  icon: Icons.shopping_cart,
                  title: 'Toko Koperasi',
                  subtitle: 'Belanja kebutuhan sehari-hari',
                  onTap: () => _showComingSoon(context, 'Toko Koperasi'),
                ),
                _buildServiceItem(
                  icon: Icons.local_shipping,
                  title: 'Pengiriman Barang',
                  subtitle: 'Layanan kurir untuk anggota',
                  onTap: () => _showComingSoon(context, 'Pengiriman Barang'),
                ),
                _buildServiceItem(
                  icon: Icons.event,
                  title: 'Event & Kegiatan',
                  subtitle: 'Informasi acara koperasi',
                  onTap: () => _showComingSoon(context, 'Event & Kegiatan'),
                ),
              ],
            ),

            const SizedBox(height: 16),

            _buildServiceSection(
              title: 'Informasi & Bantuan',
              services: [
                _buildServiceItem(
                  icon: Icons.help_center,
                  title: 'FAQ',
                  subtitle: 'Pertanyaan yang sering ditanyakan',
                  onTap: () => Navigator.pushNamed(context, '/help'),
                ),
                _buildServiceItem(
                  icon: Icons.headset_mic,
                  title: 'Customer Service',
                  subtitle: 'Hubungi kami untuk bantuan',
                  onTap: () => Navigator.pushNamed(context, '/contact'),
                ),
                _buildServiceItem(
                  icon: Icons.gavel,
                  title: 'Aturan Koperasi',
                  subtitle: 'AD/ART dan peraturan koperasi',
                  onTap: () => Navigator.pushNamed(context, '/rules'),
                ),
              ],
            ),

            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.lightbulb, color: Colors.amber),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Beberapa layanan masih dalam pengembangan. Kami akan segera menghadirkan fitur-fitur tersebut untuk memudahkan aktivitas Anda.',
                      style: TextStyle(color: Colors.amber.shade800, fontSize: 12),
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
                    const SnackBar(content: Text('Fitur feedback akan segera hadir')),
                  );
                },
                icon: const Icon(Icons.feedback),
                label: const Text('Berikan Saran & Masukan'),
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

  Widget _buildServiceSection({
    required String title,
    required List<Widget> services,
  }) {
    return Column(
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
        ...services,
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildServiceItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: Colors.grey.shade700),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  void _showComingSoon(BuildContext context, String serviceName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('$serviceName - Segera Hadir'),
        content: Text(
          'Layanan $serviceName sedang dalam pengembangan dan akan segera tersedia. '
          'Terima kasih atas kesabaran Anda.'
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}