// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../providers/user_provider.dart';
import 'login_screen.dart';
import 'change_pin_screen.dart';
import 'rules_screen.dart';
import 'contact_screen.dart';
import 'help_screen.dart';
import 'terms_screen.dart';
import 'personal_data_screen.dart';
import 'address_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _biometric = true;
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = context.watch<UserProvider>().user;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 28, left: 16, right: 16, bottom: 20),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(40)),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 18, offset: const Offset(0, 8))],
                ),
                child: Column(
                  children: [
                    // avatar (give Stack a bounded height to avoid infinite constraints error)
                    SizedBox(
                      height: 110,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Positioned(
                            top: 0,
                            child: Container(
                              width: 96,
                              height: 96,
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(72), border: Border.all(color: theme.cardColor, width: 4), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 12)]),
                              child: _selectedImage != null
                                ? CircleAvatar(radius: 44, backgroundImage: FileImage(_selectedImage!))
                                : const CircleAvatar(radius: 44, backgroundImage: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuC248n6FJ_nNzFTkhm2OCG1iZpkTWFVEjAU1D7SO4ijQAhv_GxoAQUcmL_AvfMJoXG4_DSdJ-4LFgDwrjWqpoXEgTAm_T-0hZpKK408nuKjuee6-i755YB3-PTLEIVyRAPsLRGFDy3c4snLUERyedyEiCjoyH545s14mkmGqlK1WOrQihKNYj9OHMILqLiYoyt3QJECLkQZ9yuRc9jdbBBYeSDbyEyqY8bM-pc1gLTJyTHwCLQT3Wq7wldRZDfNNtndXpPLCBQ180I')),
                            ),
                          ),
                          Positioned(
                            // position edit button relative to avatar center
                            top: 72,
                            left: (MediaQuery.of(context).size.width / 2) + 0,
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: _pickImage,
                                borderRadius: BorderRadius.circular(20),
                                child: Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(color: theme.colorScheme.primary, borderRadius: BorderRadius.circular(18), border: Border.all(color: theme.cardColor, width: 2)),
                                  child: const Icon(Icons.edit, color: Colors.white, size: 18),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(user.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 6),
                    Text('ID Anggota: KDMP-20240801', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(999), border: Border.all(color: Colors.green.shade100)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(width: 8, height: 8, decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.green),),
                          const SizedBox(width: 8),
                          Text('Anggota Aktif', style: TextStyle(color: Colors.green.shade700, fontWeight: FontWeight.w700, fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Informasi Pribadi
                    const Text('Informasi Pribadi', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.grey)),
                    const SizedBox(height: 8),
                    _sectionCard(
                      children: [
                        _sectionButton(icon: Icons.person, label: 'Data Diri', onTap: () => Navigator.pushNamed(context, PersonalDataScreen.routeName)),
                        _sectionButton(icon: Icons.location_on, label: 'Alamat', onTap: () => Navigator.pushNamed(context, AddressScreen.routeName)),
                      ],
                    ),

                    const SizedBox(height: 12),
                    // Keamanan
                    const Text('Keamanan', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.grey)),
                    const SizedBox(height: 8),
                    _sectionCard(
                      children: [
                        _sectionButton(icon: Icons.lock, label: 'Ubah PIN', onTap: () => Navigator.pushNamed(context, ChangePinScreen.routeName)),
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                          leading: Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.amber.shade50, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.fingerprint, color: Colors.amber)),
                          title: const Text('Biometrik'),
                          trailing: Switch.adaptive(value: _biometric, onChanged: (v) => setState(() => _biometric = v)),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),
                    // Tentang Koperasi
                    const Text('Tentang Koperasi', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.grey)),
                    const SizedBox(height: 8),
                    _sectionCard(
                      children: [
                        _sectionButton(icon: Icons.gavel, label: 'Aturan', onTap: () => Navigator.pushNamed(context, RulesScreen.routeName)),
                        _sectionButton(icon: Icons.headset_mic, label: 'Hubungi Kami', onTap: () => Navigator.pushNamed(context, ContactScreen.routeName)),
                      ],
                    ),

                    const SizedBox(height: 12),
                    // Lainnya
                    const Text('Lainnya', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.grey)),
                    const SizedBox(height: 8),
                    _sectionCard(
                      children: [
                        _sectionButton(icon: Icons.help, label: 'Pusat Bantuan', onTap: () => Navigator.pushNamed(context, HelpScreen.routeName)),
                        _sectionButton(icon: Icons.description, label: 'Syarat & Ketentuan', onTap: () => Navigator.pushNamed(context, TermsScreen.routeName)),
                      ],
                    ),

                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: _confirmLogout,
                        style: OutlinedButton.styleFrom(side: BorderSide(color: Colors.red.shade200), padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                        child: const Text('Keluar Akun', style: TextStyle(color: Colors.red)),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionCard({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(18), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 12, offset: const Offset(0, 6))]),
      child: Column(
        children: List.generate(children.length, (i) => Column(children: [children[i], if (i != children.length - 1) Divider(height: 0, color: Colors.grey.shade100)])),
      ),
    );
  }

  Widget _sectionButton({required IconData icon, required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Row(
          children: [
            Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: Colors.grey[700])),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700))),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    final source = await showDialog<ImageSource>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pilih Sumber Gambar'),
        content: const Text('Pilih dari galeri atau ambil foto baru'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(ImageSource.camera),
            child: const Text('Kamera'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(ImageSource.gallery),
            child: const Text('Galeri'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Batal'),
          ),
        ],
      ),
    );

    if (source != null) {
      final pickedFile = await _picker.pickImage(source: source);
      if (pickedFile != null) {
        setState(() {
          _selectedImage = File(pickedFile.path);
        });
      }
    }
  }

  void _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar Akun'),
        content: const Text('Yakin ingin keluar dari akun? Anda akan diarahkan ke halaman login.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Batal')),
          ElevatedButton(onPressed: () => Navigator.of(context).pop(true), style: ElevatedButton.styleFrom(backgroundColor: Colors.red), child: const Text('Keluar')),
        ],
      ),
    );

    if (confirmed == true) {
      if (!mounted) return;
      Navigator.of(context).pushNamedAndRemoveUntil(LoginScreen.routeName, (route) => false);
    }
  }
}

