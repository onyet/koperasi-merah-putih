// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../models/savings_model.dart';

class SavingsDetailScreen extends StatelessWidget {
  static const routeName = '/savings-detail';
  final SavingsType savingsType;

  const SavingsDetailScreen({super.key, required this.savingsType});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(savingsType.title),
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Balance card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.white, _getLightColor(savingsType.title)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 18, offset: const Offset(0, 8))],
                border: Border.all(color: Colors.grey.shade100),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(savingsType.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: _getColorForType(savingsType.title).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Icon(_getIconData(savingsType.icon), color: _getColorForType(savingsType.title), size: 16),
                            const SizedBox(width: 6),
                            Text('Aktif', style: TextStyle(fontWeight: FontWeight.w600, color: _getColorForType(savingsType.title))),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(savingsType.subtitle, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text('Rp', style: TextStyle(fontSize: 16, color: Colors.black54)),
                      const SizedBox(width: 6),
                      Text(
                        savingsType.amount.toStringAsFixed(0).replaceAllMapped(
                          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                          (Match m) => '${m[1]}.',
                        ),
                        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Information section
            Text('Informasi ${savingsType.title}', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade100),
              ),
              child: Column(
                children: [
                  _infoRow('Jenis Simpanan', savingsType.title),
                  const Divider(height: 20),
                  _infoRow('Deskripsi', savingsType.subtitle),
                  const Divider(height: 20),
                  _infoRow('Saldo Saat Ini', savingsType.formattedAmount),
                  const Divider(height: 20),
                  _infoRow('Status', 'Aktif'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Transaction history for this savings type
            Text('Riwayat Transaksi', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            _buildTransactionHistory(),

            const SizedBox(height: 24),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add, color: Colors.white),
                    label: const Text('Setor'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: theme.colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.history),
                    label: const Text('Riwayat Lengkap'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 96),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
        ),
        Expanded(
          flex: 3,
          child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        ),
      ],
    );
  }

  Widget _buildTransactionHistory() {
    // Mock transaction history for this savings type
    final mockTransactions = [
      {'date': '15 Sep 2025', 'description': 'Setoran Bulanan', 'amount': '+Rp 500.000', 'type': 'credit'},
      {'date': '15 Aug 2025', 'description': 'Setoran Bulanan', 'amount': '+Rp 500.000', 'type': 'credit'},
      {'date': '15 Jul 2025', 'description': 'Setoran Bulanan', 'amount': '+Rp 500.000', 'type': 'credit'},
    ];

    return Column(
      children: mockTransactions.map((transaction) {
        final isCredit = transaction['type'] == 'credit';
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade100),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 2))],
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isCredit ? Colors.green.shade50 : Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Icon(
                    isCredit ? Icons.arrow_downward : Icons.arrow_upward,
                    color: isCredit ? Colors.green : Colors.red,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(transaction['description']!, style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text(transaction['date']!, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                  ],
                ),
              ),
              Text(
                transaction['amount']!,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: isCredit ? Colors.green : Colors.red,
                ),
              ),
            ],
          ),
        );
      }).toList(),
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

  Color _getLightColor(String title) {
    switch (title) {
      case 'Simpanan Pokok':
        return Colors.blue.shade50;
      case 'Simpanan Wajib':
        return Colors.purple.shade50;
      case 'Simpanan Sukarela':
        return Colors.orange.shade50;
      default:
        return Colors.grey.shade50;
    }
  }
}