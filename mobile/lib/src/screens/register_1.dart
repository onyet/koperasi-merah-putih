import 'package:flutter/material.dart';
import '../widgets/input_field.dart';
import '../widgets/primary_button.dart';

class Register1 extends StatelessWidget {
  static const routeName = '/register-1';
  const Register1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Anggota')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const InputField(icon: Icons.badge, hint: 'NIK'),
            const SizedBox(height: 12),
            const InputField(icon: Icons.person, hint: 'Nama Lengkap'),
            const SizedBox(height: 12),
            const InputField(icon: Icons.calendar_today, hint: 'Tanggal Lahir'),
            const Spacer(),
            PrimaryButton(label: 'Lanjut', onPressed: () {
              Navigator.of(context).pushNamed('/register-2');
            }),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
