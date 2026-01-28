// ignore_for_file: unnecessary_underscores, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

class TabunganScreen extends StatelessWidget {
  static const routeName = '/tabungan';

  const TabunganScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final userProvider = context.watch<UserProvider>();
    final savings = userProvider.savings;

    return Scaffold(
      appBar: AppBar(title: const Text('Tabungan Saya'), elevation: 1),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Balance card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFFFF7ED), Color(0xFFF0F9EB)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 18, offset: const Offset(0, 8))],
              ),
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total Saldo Tabungan', style: TextStyle(color: Colors.grey[700], fontSize: 13, fontWeight: FontWeight.w600)),
                      IconButton(onPressed: () {}, icon: const Icon(Icons.visibility)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('Rp', style: TextStyle(fontSize: 16, color: Colors.black54)),
                      SizedBox(width: 6),
                      Text(userProvider.totalSavings.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.'), style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12), backgroundColor: theme.colorScheme.primary),
                          child: Column(
                            children: const [
                              Icon(Icons.add, color: Colors.white),
                              SizedBox(height: 6),
                              Text('Isi Saldo', style: TextStyle(fontSize: 12, color: Colors.white)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
                          child: Column(children: const [Icon(Icons.history), SizedBox(height: 6), Text('Riwayat', style: TextStyle(fontSize: 12))]),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
                          child: Column(children: const [Icon(Icons.analytics), SizedBox(height: 6), Text('Laporan', style: TextStyle(fontSize: 12))]),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),
            // Types
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Jenis Simpanan', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              TextButton(onPressed: () {}, child: const Text('Lihat Semua')),
            ]),
            const SizedBox(height: 8),
            Column(
              children: savings.types.map((type) => _SavingsCard(
                title: type.title,
                subtitle: type.subtitle,
                amount: type.formattedAmount,
                icon: _getIconData(type.icon),
                color: _getColorForType(type.title),
                onTap: () => Navigator.of(context).pushNamed(
                  '/savings-detail',
                  arguments: type,
                ),
              )).toList(),
            ),

            const SizedBox(height: 18),
            // CTA Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), gradient: const LinearGradient(colors: [Color(0xFF111827), Color(0xFF0F172A)])),
              child: Row(
                children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                      Text('Butuh Dana Cepat?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
                      SizedBox(height: 6),
                      Text('Ajukan pinjaman anggota dengan proses mudah dan cepat.', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ]),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      minimumSize: const Size(72, 40),
                    ),
                    child: const Text('Ajukan'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 96),
          ],
        ),
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'account_balance_wallet':
        return Icons.account_balance_wallet;
      case 'event_repeat':
        return Icons.event_repeat;
      case 'savings':
        return Icons.savings;
      default:
        return Icons.account_balance;
    }
  }

  Color _getColorForType(String title) {
    switch (title) {
      case 'Simpanan Pokok':
        return Colors.blue;
      case 'Simpanan Wajib':
        return Colors.purple;
      case 'Simpanan Sukarela':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}

class _SavingsCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amount;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const _SavingsCard({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.icon,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(18), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 12, offset: const Offset(0, 6))], border: Border.all(color: Colors.grey.shade100)),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(width: 52, height: 52, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Center(child: Icon(icon, color: color))),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w800)), const SizedBox(height: 6), Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey[600]))]),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(amount, style: const TextStyle(fontWeight: FontWeight.w800)), const SizedBox(height: 6), IconButton(onPressed: onTap, icon: const Icon(Icons.arrow_forward_ios, size: 18))])
          ],
        ),
      ),
    );
  }
}
