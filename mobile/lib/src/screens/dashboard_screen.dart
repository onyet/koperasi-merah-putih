// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../providers/notification_provider.dart';
import 'tabungan_screen.dart';
import 'history_transaction_screen.dart';
import 'dana_umum_screen.dart';
import 'struk_screen.dart';
import 'pinjaman_screen.dart';
import 'lainnya_screen.dart';
import 'notification_screen.dart';
import 'contact_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final userProvider = context.watch<UserProvider>();

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: Colors.grey.shade200,
                      child: const Icon(Icons.person, color: Colors.black54),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Selamat Pagi,', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        const SizedBox(height: 2),
                        Text(userProvider.user.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    Consumer<NotificationProvider>(
                      builder: (context, notificationProvider, child) {
                        final unreadCount = notificationProvider.unreadCount;
                        return Stack(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.of(context).pushNamed(NotificationScreen.routeName),
                              icon: const Icon(Icons.notifications),
                            ),
                            if (unreadCount > 0)
                              Positioned(
                                top: 6,
                                right: 6,
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.white, width: 1.5),
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(width: 8),
                    IconButton(onPressed: () => Navigator.of(context).pushNamed(ContactScreen.routeName), icon: const Icon(Icons.support_agent)),
                  ],
                )
              ],
            ),
          ),

          // Top card
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: InkWell(
              onTap: () => Navigator.of(context).pushNamed(TabunganScreen.routeName),
              borderRadius: BorderRadius.circular(24),
              child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFFFF7ED), Color(0xFFF0F9EB), Color(0xFFDFF7EE)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 18, offset: const Offset(0, 8))],
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Total Tabungan', style: TextStyle(fontSize: 13, color: Colors.black54, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 6),
                          Text(userProvider.formattedTotalSavings, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(color: Colors.white.withAlpha(180), borderRadius: BorderRadius.circular(20)),
                        child: Row(
                          children: [
                            Container(width: 8, height: 8, decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
                            const SizedBox(width: 8),
                            Text('Aktif', style: TextStyle(fontWeight: FontWeight.w700, color: primary)),
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Rekening', style: TextStyle(fontSize: 12, color: Colors.black54)),
                          const SizedBox(height: 6),
                          Text(userProvider.user.accountNumber, style: const TextStyle(fontFamily: 'monospace', fontWeight: FontWeight.w700)),
                        ],
                      ),
                      Row(children: [
                        Container(width: 12, height: 12, decoration: BoxDecoration(color: Colors.yellow.shade400, shape: BoxShape.circle)),
                        const SizedBox(width: 6),
                        Container(width: 12, height: 12, decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
                      ])
                    ],
                  )
                ],
              ),
            ),
          ),
          ),

          // Services grid
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Layanan Koperasi', style: TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                GridView.count(
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  children: [
                    _serviceButton(Icons.history, 'Riwayat', Colors.blue.shade50, Colors.blue, onTap: () => Navigator.of(context).pushNamed(HistoryTransactionScreen.routeName)),
                    _serviceButton(Icons.account_balance_wallet, 'Dana Umum', Colors.purple.shade50, Colors.purple, onTap: () => Navigator.of(context).pushNamed(DanaUmumScreen.routeName)),
                    _serviceButton(Icons.receipt_long, 'Struk', Colors.orange.shade50, Colors.orange, onTap: () => Navigator.of(context).pushNamed(StrukScreen.routeName)),
                    _serviceButton(Icons.savings, 'Simpanan', Colors.green.shade50, Colors.green, onTap: () => Navigator.of(context).pushNamed(TabunganScreen.routeName)),
                    _serviceButton(Icons.credit_score, 'Pinjaman', Colors.red.shade50, Colors.red, onTap: () => Navigator.of(context).pushNamed(PinjamanScreen.routeName)),
                    _serviceButton(Icons.grid_view, 'Lainnya', Colors.grey.shade50, Colors.grey, onTap: () => Navigator.of(context).pushNamed(LainnyaScreen.routeName)),
                  ],
                )
              ],
            ),
          ),

          // Recent transactions
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Transaksi Terakhir', style: TextStyle(fontWeight: FontWeight.w800)),
                    TextButton(onPressed: () => Navigator.of(context).pushNamed(HistoryTransactionScreen.routeName), child: const Text('Lihat Semua'))
                  ],
                ),
                const SizedBox(height: 8),
                Column(
                  children: userProvider.transactions.latestTransactions.map((transaction) {
                    final isIncome = transaction.type == 'income';
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: isIncome ? Colors.green.shade50 : Colors.yellow.shade50,
                          child: Icon(isIncome ? Icons.account_balance_wallet : Icons.bolt, color: Colors.black54),
                        ),
                        title: Text(transaction.title),
                        subtitle: Text(transaction.subtitle),
                        trailing: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(transaction.amount, style: TextStyle(fontWeight: FontWeight.w700, color: isIncome ? Colors.green : Colors.black)),
                            const SizedBox(height: 6),
                            Text(transaction.date, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _serviceButton(IconData icon, String label, Color bg, Color fg, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), boxShadow: [BoxShadow(color: Colors.black.withAlpha(6), blurRadius: 8)]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 44, height: 44, decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)), child: Center(child: Icon(icon, color: fg))),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
