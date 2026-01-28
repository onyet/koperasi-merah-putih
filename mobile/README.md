# KDMP — Aplikasi Anggota (Prototype UI)

Proyek Flutter untuk prototype Aplikasi Anggota Koperasi Desa Merah Putih.

Fitur yang ditambahkan (UI-focused):
- Tema dasar menggunakan **Plus Jakarta Sans** via `google_fonts` dan palet warna Emerald (sesuai desain di `/blueprint/desain/flutter`).
- Screen dasar: `SplashScreen`, `Login`, `Register (3 step)`, `Home` (Tabungan / Riwayat / Profil).
- Komponen UI sederhana: `InputField`, `PrimaryButton`.
- Navigasi via `routes` dan contoh data statis untuk preview.

Cara menjalankan:
1. Masuk ke folder `flutter`
2. Jalankan `flutter pub get`
3. Jalankan `flutter run`

Catatan:
- Ini masih prototype UI: backend, storage, dan autentikasi belum terhubung.
- Desain acuan ada di `../blueprint/desain/flutter` — silakan periksa untuk palet, ukuran, dan ikon.

Langkah selanjutnya (opsional):
- Integrasikan desain aset (logo/ikon) ke `assets/`
- Buat state management (provider/bloc) dan sambungkan ke backend API
- Tambah unit/widget tests untuk setiap screen

