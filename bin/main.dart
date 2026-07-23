import 'dart:io';

import '../lib/models/buku_ekonomi.dart';
import '../lib/models/buku_novel.dart';
import '../lib/models/buku_agama.dart';
import '../lib/models/buku_pendidikan.dart';
import '../lib/controllers/manager.dart';
import '../lib/exceptions/data_tidak_valid_exception.dart';
import '../lib/exceptions/buku_tidak_ditemukan_exception.dart';
import '../lib/exceptions/stok_tidak_cukup_exception.dart';
import '../lib/utils/formatter.dart';

final manager = PerpustakaanManager();

void seedDataAwal() {
  // Data contoh awal
  manager.tambah(BukuEkonomi('The Intelligent Investor', 'Benjamin Graham',
      1949, 150000, 5, 'Lanjutan'));
  manager.tambah(
      BukuEkonomi('Security Analysis', 'Benjamin Graham', 1934, 175000, 3, 'Lanjutan'));
  manager.tambah(
      BukuEkonomi('Rich Dad Poor Dad', 'Robert Kiyosaki', 1997, 95000, 8, 'Pemula'));
  manager.tambah(
      BukuNovel('Laskar Pelangi', 'Andrea Hirata', 2005, 85000, 6, 'Fiksi'));
  manager.tambah(BukuNovel(
      'Bumi Manusia', 'Pramoedya Ananta Toer', 1980, 90000, 4, 'Sejarah'));
  manager.tambah(
      BukuAgama('Fiqih Sunnah', 'Sayyid Sabiq', 1990, 70000, 5, 'Islam'));
  manager.tambah(
      BukuPendidikan('Sains Untuk Semua', 'Tim Penulis', 2020, 60000, 10, 'Sains'));
  manager.tambah(BukuPendidikan(
      'English Grammar in Use', 'Raymond Murphy', 2019, 120000, 7, 'English'));
}

void cetakMenu() {
  print('\n===== MENU PERPUSTAKAAN =====');
  print('1. Tambah Data');
  print('2. Lihat Semua Data');
  print('3. Cari Data');
  print('4. Hitung Total');
  print('5. Simpan Data');
  print('6. Pinjam Buku');
  print('7. Keluar');
}

void tambahDataBaru() {
  stdout.write('Kategori (1=Ekonomi, 2=Novel, 3=Agama, 4=Pendidikan): ');
  String? kategoriPilih = stdin.readLineSync();

  stdout.write('Judul       : ');
  String judul = stdin.readLineSync() ?? '';
  stdout.write('Penulis     : ');
  String penulis = stdin.readLineSync() ?? '';
  stdout.write('Tahun terbit: ');
  int tahun = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
  stdout.write('Harga       : ');
  double harga = double.tryParse(stdin.readLineSync() ?? '') ?? -1;
  stdout.write('Stok        : ');
  int stok = int.tryParse(stdin.readLineSync() ?? '') ?? -1;

  switch (kategoriPilih) {
    case '1':
      stdout.write('Level kesulitan (Pemula/Menengah/Lanjutan): ');
      String level = stdin.readLineSync() ?? 'Pemula';
      manager.tambah(BukuEkonomi(judul, penulis, tahun, harga, stok, level));
      break;
    case '2':
      stdout.write('Genre: ');
      String genre = stdin.readLineSync() ?? 'Umum';
      manager.tambah(BukuNovel(judul, penulis, tahun, harga, stok, genre));
      break;
    case '3':
      stdout.write('Agama: ');
      String agama = stdin.readLineSync() ?? 'Umum';
      manager.tambah(BukuAgama(judul, penulis, tahun, harga, stok, agama));
      break;
    case '4':
      stdout.write('Mata Pelajaran: ');
      String mapel = stdin.readLineSync() ?? 'Umum';
      manager.tambah(BukuPendidikan(judul, penulis, tahun, harga, stok, mapel));
      break;
    default:
      print('Kategori tidak dikenali, data tidak ditambahkan.');
  }
}

void cariData() {
  stdout.write('Masukkan kata kunci judul: ');
  String keyword = stdin.readLineSync() ?? '';
  var hasil = manager.cari(keyword); 
  print('Ditemukan ${hasil.length} buku:');
  for (var item in hasil) {
    item.tampilkanInfo();
  }
}

void hitungTotal() {
  print('Total nilai seluruh koleksi: ${formatRupiah(manager.hitungTotalNilaiKoleksi())}');
  print('Kategori yang tersedia   : ${manager.kategoriUnik}');
  print('Total nilai per kategori :');
  manager.totalNilaiPerKategori.forEach((kategori, total) {
    print('  - $kategori: ${formatRupiah(total)}');
  });
  if (manager.adaStokMenipis()) {
    print('Peringatan: ada buku dengan stok menipis (<=2)!');
  }
}

void pinjamData() {
  stdout.write('Judul buku yang ingin dipinjam: ');
  String judul = stdin.readLineSync() ?? '';
  manager.pinjamBuku(judul); 
}

void main() async {
  seedDataAwal();

  bool jalan = true;
  while (jalan) {
    cetakMenu();
    stdout.write('Pilih menu (1-7): ');
    String? pilihan = stdin.readLineSync();

    try {
      switch (pilihan) {
        case '1':
          tambahDataBaru();
          break;
        case '2':
          manager.tampilkanSemua();
          break;
        case '3':
          cariData();
          break;
        case '4':
          hitungTotal();
          break;
        case '5':
          await manager.simpanData();
          break;
        case '6':
          pinjamData();
          break;
        case '7':
          jalan = false;
          print('Terima kasih, sampai jumpa!');
          break;
        default:
          print('Pilihan tidak valid, coba lagi.');
      }
    } on DataTidakValidException catch (e) {
      print('Gagal: $e');
    } on BukuTidakDitemukanException catch (e) {
      print('Gagal: $e');
    } on StokTidakCukupException catch (e) {
      print('Gagal: $e');
    } catch (e) {
      print('Terjadi kesalahan tak terduga: $e');
    }
  }
}
