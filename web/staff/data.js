// Data konsisten untuk semua halaman staff - Prototype Koperasi Desa Merah Putih

// Data Anggota
const anggotaData = [
    { id: 'ANG-2023-042', nama: 'Siti Aminah', wilayah: 'Dusun Krajan', status: 'Aktif', tanggalBergabung: '2023-01-12', telepon: '081234567890', alamat: 'Jl. Raya Krajan No. 12, Desa Merah Putih', img: 'https://lh3.googleusercontent.com/aida-public/AB6AXuArh9d79tsHMBet_J5ytAeANDB9vvS2queZ7BBYOaqFAR-HvI_KojBKGlquzmd8x3lV_njPDDtaF8EqGSqCxSYYVjlzA5DD2SuVDmCH0DEss9PdLHkT0gxwaNwIAzBw64jA6FNBgW3dVvqnDDVltuPFQJ2pQjrGpTaXLnBE91rBOQgwYPh3zhwXv3aT0JwnLjMn6J7of2Gs-VK3zUSGRVVlCrpRbOSbjY4KI2gB2BbtfKSWHhNriEQKGUATssWoPQMXYvGBNlVsWlo' },
    { id: 'ANG-2023-115', nama: 'Budi Santoso', wilayah: 'Dusun Selatan', status: 'Aktif', tanggalBergabung: '2023-03-05', telepon: '081234567891', alamat: 'Jl. Selatan Indah No. 45, Desa Merah Putih', img: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDQ-rSFnYZGRSaLwFvaYsA8H-PdueYZxA71g6tFrf2wc5ph1B6AUvyWjyV9mtxGEtEfh5hcziXknbc_e2Dho34KpwQ0PiUW_doNAFOIshloLeINJB92X72TmKrNTq72-j0QiP8pfIVa4SxKBJeUna6H221ZpPpIPGErMyj1T_GCDGhsffBm5flQWHWJBaJ4RX1ync6ZejcgnahuxhwfvzdOPOnf20DvwS7GDBHni9G4aLisX9B4pObVZt3kQAdIl5TQLKcJ4AKBQ9I' },
    { id: 'ANG-2023-008', nama: 'Dewi Lestari', wilayah: 'Dusun Utara', status: 'Aktif', tanggalBergabung: '2023-02-15', telepon: '081234567892', alamat: 'Jl. Utara Damai No. 78, Desa Merah Putih', img: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBbHvaCpaT_SW5EJ7qlR1C6oL2je3iPZRM0HYGeIqTkWoYeMdVYuQATJ_1qkos_2UV79Dy4JF1dvhe6bU1qgkw_EDj6AGiUCT8rOdFMp-2iztl2sRj2VLPzkwlVrgPdVqEtH5VRVqsBjo3Ia1p7Oh1qNWFoP32s-xCm3JzITGqxSB-3RpagA3nsm2WLzJ0o0lE3lu-uUCaKVVXNGqYfFo6P24hN9hbDgAkslwpZ03XNdCUrFr2P-zAguMYzSH0MPH6aBPrUsk5-aOI' },
    { id: 'ANG-2023-156', nama: 'Ahmad Faisal', wilayah: 'Dusun Krajan', status: 'Aktif', tanggalBergabung: '2023-04-28', telepon: '081234567893', alamat: 'Jl. Krajan Baru No. 23, Desa Merah Putih', img: 'https://lh3.googleusercontent.com/aida-public/AB6AXuADRvKcwVwggO0iX7mQb-9Wbn-0eU2BsUVcHXPGs3KnJCURkWBr0BgsKpNNf5YISeC7LSSrMPNAYEEvCJBMECZdl3JeXJonIdI5G74p6fYgUQJ7z557WQG2DsTn-VV0xHTR_S8NaS0wUUUXOvt07thYKLAGyhPJsZ1_lgDgSGK4_Yg91S6nTTqWVUJin1XUhX-PapK3PCtbAbwFme6-JJAhXGln3TwO5wefyNSl3ZeJkLKMdQ0MPw6isqnwmOkAbJvpOBw9k7bVWqQ' },
    { id: 'ANG-2023-203', nama: 'Rina Sari', wilayah: 'Dusun Selatan', status: 'Aktif', tanggalBergabung: '2023-06-10', telepon: '081234567894', alamat: 'Jl. Selatan Makmur No. 56, Desa Merah Putih', img: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBbHvaCpaT_SW5EJ7qlR1C6oL2je3iPZRM0HYGeIqTkWoYeMdVYuQATJ_1qkos_2UV79Dy4JF1dvhe6bU1qgkw_EDj6AGiUCT8rOdFMp-2iztl2sRj2VLPzkwlVrgPdVqEtH5VRVqsBjo3Ia1p7Oh1qNWFoP32s-xCm3JzITGqxSB-3RpagA3nsm2WLzJ0o0lE3lu-uUCaKVVXNGqYfFo6P24hN9hbDgAkslwpZ03XNdCUrFr2P-zAguMYzSH0MPH6aBPrUsk5-aOI' },
    { id: 'ANG-2023-089', nama: 'Joko Widodo', wilayah: 'Dusun Utara', status: 'Pending', tanggalBergabung: '2023-07-22', telepon: '081234567895', alamat: 'Jl. Utara Sejahtera No. 89, Desa Merah Putih', img: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDQ-rSFnYZGRSaLwFvaYsA8H-PdueYZxA71g6tFrf2wc5ph1B6AUvyWjyV9mtxGEtEfh5hcziXknbc_e2Dho34KpwQ0PiUW_doNAFOIshloLeINJB92X72TmKrNTq72-j0QiP8pfIVa4SxKBJeUna6H221ZpPpIPGErMyj1T_GCDGhsffBm5flQWHWJBaJ4RX1ync6ZejcgnahuxhwfvzdOPOnf20DvwS7GDBHni9G4aLisX9B4pObVZt3kQAdIl5TQLKcJ4AKBQ9I' },
    { id: 'ANG-2023-167', nama: 'Maya Putri', wilayah: 'Dusun Krajan', status: 'Aktif', tanggalBergabung: '2023-08-14', telepon: '081234567896', alamat: 'Jl. Krajan Damai No. 34, Desa Merah Putih', img: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAwqOqFiqVkMAtPChePqNUayoZeG-r_FZy-2oPr8BguJENPMmahLNDi4CmduxVmEkhmYR0vMSBw1byXmRErSLoCJ6vLfo_xdA4gy4io0_yidDgpVWT0bMDh1YY_JIJVopR9Lxz1lSu_TR3zaSO83XWLnqXbW0Bgf8HuKsUQHuy6PV-Jg2K5c7mqdYoVohIkSGuHDF0r4Fu_pfxjZiflCItYiOMJ8rnEZpFwA4x01s2jjWXTkDfts1UVV_Wc9aQ5SXVAe-54yLzFyxM' },
    { id: 'ANG-2023-234', nama: 'Hendra Gunawan', wilayah: 'Dusun Selatan', status: 'Aktif', tanggalBergabung: '2023-09-05', telepon: '081234567897', alamat: 'Jl. Selatan Harmoni No. 67, Desa Merah Putih', img: 'https://lh3.googleusercontent.com/aida-public/AB6AXuArh9d79tsHMBet_J5ytAeANDB9vvS2queZ7BBYOaqFAR-HvI_KojBKGlquzmd8x3lV_njPDDtaF8EqGSqCxSYYVjlzA5DD2SuVDmCH0DEss9PdLHkT0gxwaNwIAzBw64jA6FNBgW3dVvqnDDVltuPFQJ2pQjrGpTaXLnBE91rBOQgwYPh3zhwXv3aT0JwnLjMn6J7of2Gs-VK3zUSGRVVlCrpRbOSbjY4KI2gB2BbtfKSWHhNriEQKGUATssWoPQMXYvGBNlVsWlo' },
    { id: 'ANG-2023-301', nama: 'Sri Wahyuni', wilayah: 'Dusun Utara', status: 'Aktif', tanggalBergabung: '2023-10-18', telepon: '081234567898', alamat: 'Jl. Utara Maju No. 12, Desa Merah Putih', img: 'https://lh3.googleusercontent.com/aida-public/AB6AXuADRvKcwVwggO0iX7mQb-9Wbn-0eU2BsUVcHXPGs3KnJCURkWBr0BgsKpNNf5YISeC7LSSrMPNAYEEvCJBMECZdl3JeXJonIdI5G74p6fYgUQJ7z557WQG2DsTn-VV0xHTR_S8NaS0wUUUXOvt07thYKLAGyhPJsZ1_lgDgSGK4_Yg91S6nTTqWVUJin1XUhX-PapK3PCtbAbwFme6-JJAhXGln3TwO5wefyNSl3ZeJkLKMdQ0MPw6isqnwmOkAbJvpOBw9k7bVWqQ' },
    { id: 'ANG-2023-456', nama: 'Agus Setiawan', wilayah: 'Dusun Krajan', status: 'Tidak Aktif', tanggalBergabung: '2023-11-03', telepon: '081234567899', alamat: 'Jl. Krajan Indah No. 45, Desa Merah Putih', img: 'https://lh3.googleusercontent.com/aida-public/AB6AXuArh9d79tsHMBet_J5ytAeANDB9vvS2queZ7BBYOaqFAR-HvI_KojBKGlquzmd8x3lV_njPDDtaF8EqGSqCxSYYVjlzA5DD2SuVDmCH0DEss9PdLHkT0gxwaNwIAzBw64jA6FNBgW3dVvqnDDVltuPFQJ2pQjrGpTaXLnBE91rBOQgwYPh3zhwXv3aT0JwnLjMn6J7of2Gs-VK3zUSGRVVlCrpRbOSbjY4KI2gB2BbtfKSWHhNriEQKGUATssWoPQMXYvGBNlVsWlo' },
    { id: 'ANG-2023-567', nama: 'Linda Kusuma', wilayah: 'Dusun Selatan', status: 'Aktif', tanggalBergabung: '2023-12-27', telepon: '081234567800', alamat: 'Jl. Selatan Damai No. 78, Desa Merah Putih', img: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDQ-rSFnYZGRSaLwFvaYsA8H-PdueYZxA71g6tFrf2wc5ph1B6AUvyWjyV9mtxGEtEfh5hcziXknbc_e2Dho34KpwQ0PiUW_doNAFOIshloLeINJB92X72TmKrNTq72-j0QiP8pfIVa4SxKBJeUna6H221ZpPpIPGErMyj1T_GCDGhsffBm5flQWHWJBaJ4RX1ync6ZejcgnahuxhwfvzdOPOnf20DvwS7GDBHni9G4aLisX9B4pObVZt3kQAdIl5TQLKcJ4AKBQ9I' },
    { id: 'ANG-2023-678', nama: 'Rudi Hartono', wilayah: 'Dusun Utara', status: 'Aktif', tanggalBergabung: '2024-01-15', telepon: '081234567801', alamat: 'Jl. Utara Harmoni No. 23, Desa Merah Putih', img: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBbHvaCpaT_SW5EJ7qlR1C6oL2je3iPZRM0HYGeIqTkWoYeMdVYuQATJ_1qkos_2UV79Dy4JF1dvhe6bU1qgkw_EDj6AGiUCT8rOdFMp-2iztl2sRj2VLPzkwlVrgPdVqEtH5VRVqsBjo3Ia1p7Oh1qNWFoP32s-xCm3JzITGqxSB-3RpagA3nsm2WLzJ0o0lE3lu-uUCaKVVXNGqYfFo6P24hN9hbDgAkslwpZ03XNdCUrFr2P-zAguMYzSH0MPH6aBPrUsk5-aOI' }
];

// Data Pinjaman
const pinjamanData = [
    { id: 'ANG-2023-042', nama: 'Siti Aminah', jumlah: 'Rp 5.000.000', tenor: '12 Bulan', status: 'Lancar', img: anggotaData.find(a => a.id === 'ANG-2023-042').img },
    { id: 'ANG-2023-115', nama: 'Budi Santoso', jumlah: 'Rp 12.500.000', tenor: '24 Bulan', status: 'Menunggak', img: anggotaData.find(a => a.id === 'ANG-2023-115').img },
    { id: 'ANG-2023-008', nama: 'Dewi Lestari', jumlah: 'Rp 3.000.000', tenor: '6 Bulan', status: 'Lancar', img: anggotaData.find(a => a.id === 'ANG-2023-008').img },
    { id: 'ANG-2023-156', nama: 'Ahmad Faisal', jumlah: 'Rp 15.000.000', tenor: '36 Bulan', status: 'Lancar', img: anggotaData.find(a => a.id === 'ANG-2023-156').img },
    { id: 'ANG-2023-203', nama: 'Rina Sari', jumlah: 'Rp 8.500.000', tenor: '18 Bulan', status: 'Lancar', img: anggotaData.find(a => a.id === 'ANG-2023-203').img },
    { id: 'ANG-2023-089', nama: 'Joko Widodo', jumlah: 'Rp 25.000.000', tenor: '48 Bulan', status: 'Menunggak', img: anggotaData.find(a => a.id === 'ANG-2023-089').img },
    { id: 'ANG-2023-167', nama: 'Maya Putri', jumlah: 'Rp 4.200.000', tenor: '8 Bulan', status: 'Lancar', img: anggotaData.find(a => a.id === 'ANG-2023-167').img },
    { id: 'ANG-2023-234', nama: 'Hendra Gunawan', jumlah: 'Rp 12.750.000', tenor: '24 Bulan', status: 'Menunggak', img: anggotaData.find(a => a.id === 'ANG-2023-234').img },
    { id: 'ANG-2023-301', nama: 'Sri Wahyuni', jumlah: 'Rp 6.800.000', tenor: '15 Bulan', status: 'Lancar', img: anggotaData.find(a => a.id === 'ANG-2023-301').img }
];

// Data Simpanan
const simpananData = [
    { id: 'ANG-2023-042', nama: 'Siti Aminah', jumlah: 'Rp 2.500.000', jenis: 'Simpanan Pokok', status: 'Aktif', img: anggotaData.find(a => a.id === 'ANG-2023-042').img },
    { id: 'ANG-2023-115', nama: 'Budi Santoso', jumlah: 'Rp 1.200.000', jenis: 'Simpanan Wajib', status: 'Aktif', img: anggotaData.find(a => a.id === 'ANG-2023-115').img },
    { id: 'ANG-2023-008', nama: 'Dewi Lestari', jumlah: 'Rp 800.000', jenis: 'Simpanan Sukarela', status: 'Aktif', img: anggotaData.find(a => a.id === 'ANG-2023-008').img },
    { id: 'ANG-2023-156', nama: 'Ahmad Faisal', jumlah: 'Rp 3.500.000', jenis: 'Simpanan Pokok', status: 'Aktif', img: anggotaData.find(a => a.id === 'ANG-2023-156').img },
    { id: 'ANG-2023-203', nama: 'Rina Sari', jumlah: 'Rp 950.000', jenis: 'Simpanan Wajib', status: 'Aktif', img: anggotaData.find(a => a.id === 'ANG-2023-203').img },
    { id: 'ANG-2023-089', nama: 'Joko Widodo', jumlah: 'Rp 2.100.000', jenis: 'Simpanan Sukarela', status: 'Aktif', img: anggotaData.find(a => a.id === 'ANG-2023-089').img }
];

// Data Produk
const produkData = [
    { id: 'PRD-001', nama: 'Pupuk Urea 50kg', kategori: 'Pupuk', harga: 350000, stok: 45, status: 'Tersedia', img: 'https://via.placeholder.com/100x100/10b981/ffffff?text=Pupuk' },
    { id: 'PRD-002', nama: 'Bibit Padi IR64', kategori: 'Bibit', harga: 25000, stok: 120, status: 'Tersedia', img: 'https://via.placeholder.com/100x100/059669/ffffff?text=Bibit' },
    { id: 'PRD-003', nama: 'Pestisida Organik', kategori: 'Pestisida', harga: 150000, stok: 8, status: 'Stok Rendah', img: 'https://via.placeholder.com/100x100/dc2626/ffffff?text=Pestisida' },
    { id: 'PRD-004', nama: 'Traktor Mini', kategori: 'Alat', harga: 25000000, stok: 2, status: 'Tersedia', img: 'https://via.placeholder.com/100x100/7c3aed/ffffff?text=Traktor' },
    { id: 'PRD-005', nama: 'Benih Jagung', kategori: 'Bibit', harga: 75000, stok: 0, status: 'Habis', img: 'https://via.placeholder.com/100x100/ea580c/ffffff?text=Jagung' },
    { id: 'PRD-006', nama: 'Pupuk NPK 25kg', kategori: 'Pupuk', harga: 275000, stok: 67, status: 'Tersedia', img: 'https://via.placeholder.com/100x100/0891b2/ffffff?text=NPK' }
];

// Data Dashboard
const dashboardStats = {
    totalTransaksi: 1284,
    verifikasiTertunda: 42,
    totalAnggota: anggotaData.length,
    totalPinjaman: pinjamanData.reduce((sum, p) => sum + parseInt(p.jumlah.replace(/[^\d]/g, '')), 0),
    totalSimpanan: simpananData.reduce((sum, s) => sum + parseInt(s.jumlah.replace(/[^\d]/g, '')), 0),
    produkStokRendah: produkData.filter(p => p.stok < 10).length
};

// Data Transaksi Terbaru
const transaksiTerbaru = [
    { id: 'TRX-2024-001', anggota: 'Siti Aminah', jenis: 'Pinjaman', jumlah: 'Rp 5.000.000', waktu: '2 menit yang lalu', status: 'Berhasil' },
    { id: 'TRX-2024-002', anggota: 'Budi Santoso', jenis: 'Simpanan', jumlah: 'Rp 500.000', waktu: '15 menit yang lalu', status: 'Berhasil' },
    { id: 'TRX-2024-003', anggota: 'Dewi Lestari', jenis: 'Pembelian', jumlah: 'Rp 350.000', waktu: '1 jam yang lalu', status: 'Berhasil' },
    { id: 'TRX-2024-004', anggota: 'Ahmad Faisal', jenis: 'Pinjaman', jumlah: 'Rp 15.000.000', waktu: '2 jam yang lalu', status: 'Pending' },
    { id: 'TRX-2024-005', anggota: 'Rina Sari', jenis: 'Simpanan', jumlah: 'Rp 200.000', waktu: '3 jam yang lalu', status: 'Berhasil' }
];