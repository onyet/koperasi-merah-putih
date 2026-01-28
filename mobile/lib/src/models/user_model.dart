class UserModel {
  final String name;
  final String accountNumber;

  UserModel({
    required this.name,
    required this.accountNumber,
  });

  // Factory method untuk membuat instance dari data dummy atau API
  factory UserModel.dummy() {
    return UserModel(
      name: 'Budi Santoso',
      accountNumber: '1095 •••• 8558',
    );
  }
}