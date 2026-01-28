// ignore_for_file: unnecessary_underscores, deprecated_member_use, annotate_overrides

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../models/transaction_model.dart';

class HistoryTransactionScreen extends StatefulWidget {
  static const routeName = '/history';

  const HistoryTransactionScreen({super.key});

  @override
  State<HistoryTransactionScreen> createState() => _HistoryTransactionScreenState();
}

class _HistoryTransactionScreenState extends State<HistoryTransactionScreen> {
  int _selectedFilter = 0;

  final List<String> _filters = ['All', 'Income', 'Expense', 'Pending'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final transactions = context.watch<UserProvider>().transactions;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Transaksi'),
        elevation: 1,
      ),
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: _ChipsHeaderDelegate(
              child: Container(
                color: theme.scaffoldBackgroundColor,
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(_filters.length, (i) {
                      final selected = i == _selectedFilter;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedFilter = i),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: selected ? theme.primaryColorDark : theme.cardColor,
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: selected ? Colors.transparent : Colors.grey.shade200),
                              boxShadow: selected ? [BoxShadow(color: theme.primaryColor.withOpacity(0.08), blurRadius: 8, offset: const Offset(0, 3))] : null,
                            ),
                            child: Text(_filters[i], style: TextStyle(color: selected ? Colors.white : theme.textTheme.bodyMedium?.color, fontWeight: selected ? FontWeight.w700 : FontWeight.w600, fontSize: 13)),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
              minExtent: 58,
              maxExtent: 58,
            ),
          ),

          // Sections
          for (final section in transactions.sections)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 16, 12, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(section.month, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey[600])),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: theme.cardColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.grey.shade100),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 12, offset: const Offset(0, 6))],
                      ),
                      child: Column(
                        children: List.generate(section.transactions.length, (i) {
                          final item = section.transactions[i];
                          final isLast = i == section.transactions.length - 1;
                          final isIncome = item.type == 'income';
                          return Column(
                            children: [
                              InkWell(
                                onTap: () => _showReceipt(item),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 44,
                                        height: 44,
                                        decoration: BoxDecoration(
                                          color: isIncome ? Colors.green.shade50 : Colors.yellow.shade50,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Center(child: Icon(isIncome ? Icons.account_balance_wallet : Icons.bolt, color: isIncome ? Colors.green : Colors.orange)),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                                            const SizedBox(height: 4),
                                            Text(item.subtitle, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Text(item.amount, style: TextStyle(fontWeight: FontWeight.w800, color: isIncome ? Colors.green : Colors.black)),
                                          const SizedBox(height: 6),
                                          Text(item.date, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              if (!isLast) Divider(height: 0, color: Colors.grey.shade100),
                            ],
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // spacer to account for bottom navigation / floating button
          const SliverToBoxAdapter(child: SizedBox(height: 96)),
        ],
      ),
    );
  }

  void _showReceipt(Transaction item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final theme = Theme.of(context);
        return DraggableScrollableSheet(
          initialChildSize: 0.55,
          minChildSize: 0.32,
          maxChildSize: 0.95,
          builder: (context, controller) {
            return Container(
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 12)],
              ),
              child: SingleChildScrollView(
                controller: controller,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16, 12, 16, MediaQuery.of(context).viewInsets.bottom + 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(4))),
                      const SizedBox(height: 12),
                      Text(item.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 6),
                      Text(item.date, style: TextStyle(color: Colors.grey[600])),
                      const SizedBox(height: 16),
                      Text(item.amount, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 16),

                      // transaction details
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: theme.cardColor, borderRadius: BorderRadius.circular(12)),
                        child: Column(
                          children: [
                            _detailRow('Payment Type', (item.type == 'income') ? 'Income' : (item.type == 'expense') ? 'Expense' : 'Other'),
                            const Divider(height: 16, thickness: 1),
                            _detailRow('Ref Number', item.subtitle),
                            const Divider(height: 16, thickness: 1),
                            _detailRow('Merchant', item.subtitle),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // authenticity + actions
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: theme.cardColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade100)),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Authenticity Code', style: TextStyle(fontSize: 12, color: Colors.grey)),
                                  const SizedBox(height: 6),
                                  Text(item.subtitle, style: const TextStyle(fontFamily: 'monospace')),
                                ],
                              ),
                            ),
                            ElevatedButton.icon(
                              onPressed: () {
                                Navigator.of(context).pop();
                                ScaffoldMessenger.of(this.context).showSnackBar(const SnackBar(content: Text('Share action (placeholder)')));
                              },
                              icon: const Icon(Icons.share),
                              label: const Text('Share'),
                            )
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                Navigator.of(context).pop();
                                ScaffoldMessenger.of(this.context).showSnackBar(const SnackBar(content: Text('Download action (placeholder)')));
                              },
                              icon: const Icon(Icons.download),
                              label: const Text('Download'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: const Text('Close'),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _detailRow(String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

class _ChipsHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  @override
  final double minExtent;
  @override
  final double maxExtent;

  _ChipsHeaderDelegate({required this.child, required this.minExtent, required this.maxExtent});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    // Ensure the child is sized to the declared extent to avoid inconsistent
    // geometry where layoutExtent > paintExtent (can happen on tight viewports).
    final currentHeight = (maxExtent - shrinkOffset).clamp(minExtent, maxExtent);
    return SizedBox(height: currentHeight, child: child);
  }

  @override
  bool shouldRebuild(covariant _ChipsHeaderDelegate oldDelegate) => oldDelegate.child != child || oldDelegate.maxExtent != maxExtent || oldDelegate.minExtent != minExtent;
}
