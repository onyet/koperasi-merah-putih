import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';

class Register3 extends StatelessWidget {
  static const routeName = '/register-3';
  const Register3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Anggota (3/3)')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Unggah foto KTP (opsional)'),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: () {}, child: const Text('Pilih Foto')),
            const Spacer(),
            PrimaryButton(label: 'Kirim Pendaftaran', onPressed: () {
              Navigator.of(context).pushReplacementNamed('/home');
            }),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
