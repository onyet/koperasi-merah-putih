// ignore_for_file: deprecated_member_use, unnecessary_const

import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  static const routeName = '/help';

  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pusat Bantuan'),
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.colorScheme.primary.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.help_center, color: theme.colorScheme.primary, size: 32),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Butuh Bantuan?',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Temukan jawaban untuk pertanyaan umum Anda',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _buildHelpSection(
              title: 'Akun & Login',
              questions: [
                _buildQuestionItem(
                  question: 'Bagaimana cara mengubah PIN?',
                  answer: 'Buka menu Profil > Keamanan > Ubah PIN. Masukkan PIN saat ini, PIN baru (6 digit), dan konfirmasi PIN baru.',
                ),
                _buildQuestionItem(
                  question: 'Lupa PIN, apa yang harus dilakukan?',
                  answer: 'Hubungi customer service melalui WhatsApp atau datang langsung ke kantor koperasi dengan membawa KTP untuk verifikasi identitas.',
                ),
                _buildQuestionItem(
                  question: 'Bagaimana cara mengaktifkan biometrik?',
                  answer: 'Buka menu Profil > Keamanan > Biometrik. Pastikan perangkat Anda mendukung fingerprint atau face recognition.',
                ),
              ],
            ),

            _buildHelpSection(
              title: 'Tabungan & Transaksi',
              questions: [
                _buildQuestionItem(
                  question: 'Berapa minimal setoran awal?',
                  answer: 'Minimal setoran awal untuk tabungan pokok adalah Rp 100.000 dan simpanan wajib Rp 50.000 per bulan.',
                ),
                _buildQuestionItem(
                  question: 'Bagaimana cara menarik tabungan?',
                  answer: 'Kunjungi kantor koperasi dengan membawa buku tabungan dan KTP. Penarikan dapat dilakukan minimal 1 bulan setelah setoran awal.',
                ),
                _buildQuestionItem(
                  question: 'Apa itu Sisa Hasil Usaha (SHU)?',
                  answer: 'SHU adalah bagian keuntungan koperasi yang dibagikan kepada anggota berdasarkan jasa yang diberikan selama satu tahun buku.',
                ),
              ],
            ),

            _buildHelpSection(
              title: 'Pinjaman & Simpan Pinjam',
              questions: [
                _buildQuestionItem(
                  question: 'Berapa maksimal pinjaman yang bisa diajukan?',
                  answer: 'Maksimal pinjaman adalah 3x dari total simpanan yang dimiliki anggota, dengan jaminan yang sesuai ketentuan.',
                ),
                _buildQuestionItem(
                  question: 'Berapa lama proses persetujuan pinjaman?',
                  answer: 'Proses persetujuan pinjaman membutuhkan waktu 3-7 hari kerja setelah semua dokumen lengkap dan verifikasi selesai.',
                ),
                _buildQuestionItem(
                  question: 'Bagaimana cara menghitung angsuran?',
                  answer: 'Angsuran dihitung berdasarkan sistem anuitas dengan bunga flat. Gunakan kalkulator pinjaman di aplikasi untuk estimasi.',
                ),
              ],
            ),

            _buildHelpSection(
              title: 'Teknis Aplikasi',
              questions: [
                _buildQuestionItem(
                  question: 'Aplikasi tidak bisa dibuka, apa yang harus dilakukan?',
                  answer: 'Coba restart aplikasi atau restart perangkat. Pastikan aplikasi sudah diupdate ke versi terbaru di Play Store/App Store.',
                ),
                _buildQuestionItem(
                  question: 'Bagaimana cara mengubah foto profil?',
                  answer: 'Buka menu Profil > Foto Profil > Pilih dari Galeri atau Kamera. Pastikan foto berukuran maksimal 5MB.',
                ),
                _buildQuestionItem(
                  question: 'Data tidak tersimpan, kenapa?',
                  answer: 'Periksa koneksi internet Anda. Jika masalah berlanjut, hubungi customer service untuk bantuan lebih lanjut.',
                ),
              ],
            ),

            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.chat, color: Colors.green),
                      const SizedBox(width: 12),
                      const Text(
                        'Masih Butuh Bantuan?',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Jika pertanyaan Anda tidak terjawab di atas, hubungi customer service kami untuk bantuan lebih lanjut.',
                    style: const TextStyle(color: Colors.green, fontSize: 14),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Navigate to contact screen
                        Navigator.pushNamed(context, '/contact');
                      },
                      icon: const Icon(Icons.headset_mic),
                      label: const Text('Hubungi Customer Service'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Center(
              child: TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Fitur feedback akan segera hadir')),
                  );
                },
                child: const Text('Kirim Feedback Aplikasi'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHelpSection({
    required String title,
    required List<Widget> questions,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 12),
        ...questions,
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildQuestionItem({
    required String question,
    required String answer,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              answer,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}