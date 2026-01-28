// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _nikController = TextEditingController();
  final TextEditingController _pinController = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _nikController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  Widget _header(BuildContext context, Color primary) {
    return Container(
      height: 320,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(48)),
        gradient: const LinearGradient(colors: [Color(0xFFFDE68A), Color(0xFFD1FAE5), Color(0xFFDBEAFE)], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: Stack(
        children: [
          // decorative blurred circles
          Positioned(top: -40, right: -30, child: Container(width: 160, height: 160, decoration: BoxDecoration(color: const Color(0xFFFDE68A).withAlpha(40), shape: BoxShape.circle),)),
          Positioned(bottom: -30, left: -20, child: Container(width: 180, height: 180, decoration: BoxDecoration(color: const Color(0xFFD1FAE5).withAlpha(40), shape: BoxShape.circle),)),
          Positioned(top: 10, left: 20, child: Container(width: 120, height: 120, decoration: BoxDecoration(color: const Color(0xFFDBEAFE).withAlpha(40), shape: BoxShape.circle),)),

          // centered logo & texts
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(153),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [BoxShadow(color: Colors.black.withAlpha(12), blurRadius: 24, offset: const Offset(0, 10))],
                    border: Border.all(color: Colors.white.withAlpha(140)),
                  ),
                  child: Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        width: 56,
                        height: 56,
                        child: Image.asset(
                          'assets/logo.png',
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stack) => Icon(Icons.diversity_3, size: 48, color: primary),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text('Koperasi Desa', style: Theme.of(context).textTheme.titleLarge),
                Text('Merah Putih', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: primary, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text('Maju Bersama, Sejahtera Bersama', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[600])),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(top: false,
        child: Center(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                children: [
                  _header(context, primary),
                  Transform.translate(
                    offset: const Offset(0, -48),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: [BoxShadow(color: Colors.black.withAlpha(12), blurRadius: 18, offset: const Offset(0, 8))],
                      ),
                      child: Column(
                        children: [
                          Text('Masuk ke Akun Anggota', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                          const SizedBox(height: 8),
                          Text('Gunakan NIK atau nomor HP yang terdaftar untuk mengakses layanan.', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[600])),
                          const SizedBox(height: 16),

                          // NIK input
                          TextField(
                            controller: _nikController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.person, color: Colors.grey[400]),
                              hintText: 'NIK / Nomor HP',
                              filled: true,
                              fillColor: Colors.grey[50],
                              contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide(color: Colors.grey.shade200)),
                              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide(color: Colors.grey.shade200)),
                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide(color: primary)),
                            ),
                          ),
                          const SizedBox(height: 12),

                          // PIN input with toggle
                          StatefulBuilder(builder: (context, setState) {
                            return TextField(
                              controller: _pinController,
                              obscureText: _obscure,
                              decoration: InputDecoration(
                                prefixIcon: Icon(Icons.lock, color: Colors.grey[400]),
                                hintText: 'PIN / Kata Sandi',
                                filled: true,
                                fillColor: Colors.grey[50],
                                contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide(color: Colors.grey.shade200)),
                                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide(color: Colors.grey.shade200)),
                                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide(color: primary)),
                                suffixIcon: IconButton(
                                  icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility, color: Colors.grey[600]),
                                  onPressed: () => setState(() => _obscure = !_obscure),
                                ),
                              ),
                            );
                          }),

                          const SizedBox(height: 8),
                          Align(alignment: Alignment.centerRight, child: TextButton(onPressed: () {}, child: Text('Lupa PIN?', style: TextStyle(color: primary)))),
                          const SizedBox(height: 6),
                          PrimaryButton(label: 'Masuk', onPressed: () {
                            Navigator.of(context).pushReplacementNamed('/home', arguments: 0);
                          }),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed('/register');
                    },
                    child: Text.rich(
                      TextSpan(children: [TextSpan(text: 'Belum terdaftar? '), TextSpan(text: 'Daftar Anggota', style: TextStyle(color: primary, fontWeight: FontWeight.w700))]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
