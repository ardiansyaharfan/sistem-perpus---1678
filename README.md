# UAS Pemrograman Berorientasi Objek (Dart)
- Nama  : Ahmad Ardiansyah Arfan Wibowo
- NIM   : 251240001678
- Tema  : Sistem Perpustakaan


## Deskripsi Aplikasi
Aplikasi CLI (terminal) untuk mengelola koleksi buku perpustakaan dengan
4 kategori buku:
- Ekonomi 
- Novel 
- Agama 
- Pendidikan 


## Struktur Folder
project_uas/
├── bin/
│   └── main.dart
├── lib/
│   ├── models/
│   │   ├── item.dart
│   │   ├── buku_ekonomi.dart
│   │   ├── buku_novel.dart
│   │   ├── buku_agama.dart
│   │   └── buku_pendidikan.dart
│   ├── controllers/
│   │   └── manager.dart
│   ├── exceptions/
│   │   ├── data_tidak_valid_exception.dart
│   │   ├── buku_tidak_ditemukan_exception.dart
│   │   └── stok_tidak_cukup_exception.dart
│   └── utils/
│       └── formatter.dart
├── pubspec.yaml
└── README.md
Noted: Utility sbg tambahan fungsi untuk formatting rupiah


## Fitur Menu
===== MENU PERPUSTAKAAN =====
1. Tambah Data
2. Lihat Semua Data
3. Cari Data
4. Hitung Total
5. Simpan Data
6. Pinjam Buku
7. Keluar


## Cara Running Program
1. Pastikan Dart SDK sudah terinstall untuk cek bisa ke terminal dan ketik (`dart --version`)
2. Ektrak file Zip
2. Masuk ke folder project lewat Vs Code/CMD
3. Jalankan program: dengan mengetik (`dart run bin/main.dart`)
4. Ikuti instruksi menu yang ada