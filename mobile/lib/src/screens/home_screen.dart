import 'package:flutter/material.dart';
import 'tabungan_screen.dart';
import 'history_transaction_screen.dart';
import 'profile_screen.dart';
import 'dashboard_screen.dart';
import 'scan_screen.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = const [DashboardScreen(), HistoryTransactionScreen(), TabunganScreen(), ProfileScreen()];

    // If route passed an initial index, use it
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is int && args >= 0 && args < _pages.length) {
        setState(() {
          _currentIndex = args;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    // smaller consistent nav bar height and padding to avoid large gaps
    final navBarHeight = 64.0;

    return Scaffold(
      body: SafeArea(bottom: false, child: _pages[_currentIndex]),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          height: navBarHeight,
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          decoration: BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor, border: Border(top: BorderSide(color: Colors.grey.shade200))),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _navItem(Icons.home, 'Home', 0),
              _navItem(Icons.history, 'Riwayat', 1),
              // center big button
              GestureDetector(
                onTap: () => Navigator.of(context).pushNamed(QrScanScreen.routeName),
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(28), boxShadow: [BoxShadow(color: primary.withAlpha(60), blurRadius: 16)]),
                  child: const Icon(Icons.qr_code, color: Colors.white, size: 28),
                ),
              ),
              _navItem(Icons.savings, 'Tabungan', 2),
              _navItem(Icons.person, 'Akun', 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final selected = index == _currentIndex;
    return InkWell(
      onTap: () => setState(() => _currentIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: selected ? Theme.of(context).colorScheme.primary : Colors.grey[500]),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 11, color: selected ? Theme.of(context).colorScheme.primary : Colors.grey[600])),
        ],
      ),
    );
  }
}
