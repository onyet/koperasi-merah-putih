class SavingsType {
  final String title;
  final String subtitle;
  final double amount;
  final String icon; // Nama icon dari Icons

  SavingsType({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.icon,
  });

  String get formattedAmount {
    return 'Rp ${amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
  }
}

class SavingsData {
  final List<SavingsType> types;

  SavingsData({required this.types});

  factory SavingsData.dummy() {
    return SavingsData(types: [
      SavingsType(
        title: 'Simpanan Pokok',
        subtitle: 'Setoran Awal Keanggotaan',
        amount: 5000000.0,
        icon: 'account_balance_wallet',
      ),
      SavingsType(
        title: 'Simpanan Wajib',
        subtitle: 'Setoran Rutin Bulanan',
        amount: 4500000.0,
        icon: 'event_repeat',
      ),
      SavingsType(
        title: 'Simpanan Sukarela',
        subtitle: 'Tabungan Bebas Harian',
        amount: 3000000.0,
        icon: 'savings',
      ),
    ]);
  }
}