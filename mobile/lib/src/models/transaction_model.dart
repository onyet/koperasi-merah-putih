class Transaction {
  final String title;
  final String subtitle;
  final String amount;
  final String date;
  final String type; // 'income', 'expense', 'pending'

  Transaction({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.date,
    required this.type,
  });
}

class TransactionSection {
  final String month;
  final List<Transaction> transactions;

  TransactionSection({
    required this.month,
    required this.transactions,
  });
}

class TransactionData {
  final List<TransactionSection> sections;

  TransactionData({required this.sections});

  factory TransactionData.dummy() {
    return TransactionData(sections: [
      TransactionSection(
        month: 'September 2025',
        transactions: [
          Transaction(
            title: 'PLN Token Purchase',
            subtitle: 'ID: 32123456789',
            amount: '-Rp 85.600',
            date: '06/09/2025',
            type: 'expense',
          ),
          Transaction(
            title: 'QRIS Alfamart',
            subtitle: 'Central City Mall',
            amount: '-Rp 25.500',
            date: '06/09/2025',
            type: 'expense',
          ),
          Transaction(
            title: 'Savings Deposit',
            subtitle: 'Monthly auto-save',
            amount: '+Rp 500.000',
            date: '05/09/2025',
            type: 'income',
          ),
        ],
      ),
      TransactionSection(
        month: 'August 2025',
        transactions: [
          Transaction(
            title: 'Internet Bill',
            subtitle: 'Indihome Sept',
            amount: '-Rp 350.000',
            date: '28/08/2025',
            type: 'expense',
          ),
          Transaction(
            title: 'Coffee Shop',
            subtitle: 'Janji Jiwa',
            amount: '-Rp 22.000',
            date: '27/08/2025',
            type: 'expense',
          ),
        ],
      ),
    ]);
  }

  // Get latest transactions (first 3 from most recent section)
  List<Transaction> get latestTransactions {
    if (sections.isEmpty) return [];
    return sections.first.transactions.take(3).toList();
  }

  // Get all transactions from all sections
  List<Transaction> get allTransactions {
    return sections.expand((section) => section.transactions).toList();
  }
}