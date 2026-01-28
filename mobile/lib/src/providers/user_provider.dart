import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/savings_model.dart';
import '../models/transaction_model.dart';

class UserProvider with ChangeNotifier {
  UserModel _user = UserModel.dummy();
  SavingsData _savings = SavingsData.dummy();
  TransactionData _transactions = TransactionData.dummy();

  UserModel get user => _user;
  SavingsData get savings => _savings;
  TransactionData get transactions => _transactions;

  // Computed total savings from savings types
  double get totalSavings => _savings.types.fold(0.0, (sum, type) => sum + type.amount);

  String get formattedTotalSavings {
    return 'Rp ${totalSavings.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
  }

  void updateUser(UserModel newUser) {
    _user = newUser;
    notifyListeners();
  }

  // Method untuk update total savings - tapi sekarang computed
  void updateTotalSavings(double newTotal) {
    // Tidak digunakan lagi karena computed
  }

  void updateSavings(SavingsData newSavings) {
    _savings = newSavings;
    notifyListeners();
  }

  void updateTransactions(TransactionData newTransactions) {
    _transactions = newTransactions;
    notifyListeners();
  }
}