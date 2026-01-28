import 'package:flutter/material.dart';
import '../widgets/input_field.dart';
import '../widgets/primary_button.dart';

class Register2 extends StatelessWidget {
  static const routeName = '/register-2';
  const Register2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Anggota (2/3)')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const InputField(icon: Icons.home, hint: 'Alamat KTP'),
            const SizedBox(height: 12),
            const InputField(icon: Icons.phone, hint: 'No HP'),
            const Spacer(),
            PrimaryButton(label: 'Lanjut', onPressed: () {
              Navigator.of(context).pushNamed('/register-3');
            }),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
