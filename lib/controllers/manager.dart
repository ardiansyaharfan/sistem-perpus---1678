import '../models/item.dart';
import '../exceptions/buku_tidak_ditemukan_exception.dart';
import '../exceptions/stok_tidak_cukup_exception.dart';


class PerpustakaanManager {
  final List<Item> _koleksi = [];

  void tambah(Item item) {
    _koleksi.add(item);
    print('Buku "${item.judul}" berhasil ditambahkan ke koleksi.');
  }

  void tampilkanSemua() {
    if (_koleksi.isEmpty) {
      print('Koleksi masih kosong.');
      return;
    }
    for (var item in _koleksi) {
      item.tampilkanInfo();
    }
  }

  
  List<Item> cari(String keyword) {
    List<Item> hasil = _koleksi
        .where((item) => item.judul.toLowerCase().contains(keyword.toLowerCase()))
        .toList();

    if (hasil.isEmpty) {
      throw BukuTidakDitemukanException(
          'Buku dengan kata kunci "$keyword" tidak ditemukan.');
    }
    return hasil;
  }

  Set<String> get kategoriUnik => _koleksi.map((item) => item.kategori).toSet();

  Map<String, double> get totalNilaiPerKategori {
    Map<String, double> hasil = {};
    for (var kategori in kategoriUnik) {
      double total = _koleksi
          .where((item) => item.kategori == kategori)
          .fold(0.0, (sum, item) => sum + (item.harga * item.stok));
      hasil[kategori] = total;
    }
    return hasil;
  }

  double hitungTotalNilaiKoleksi() {
    return _koleksi.fold(0.0, (total, item) => total + (item.harga * item.stok));
  }

  bool adaStokMenipis() => _koleksi.any((item) => item.stok <= 2);
  bool semuaStokAman() => _koleksi.every((item) => item.stok > 0);

  void pinjamBuku(String judul) {
    Item? item = _koleksi
        .where((i) => i.judul.toLowerCase() == judul.toLowerCase())
        .firstOrNull;

    if (item == null) {
      throw BukuTidakDitemukanException('Buku "$judul" tidak ada di koleksi.');
    }
    if (item.stok <= 0) {
      throw StokTidakCukupException('Stok buku "$judul" habis, tidak bisa dipinjam.');
    }
    item.stok = item.stok - 1;
    print('Buku "$judul" berhasil dipinjam. Sisa stok: ${item.stok}');
  }

  // Simulasi async: menyimpan data (misal ke file/server) butuh waktu.
  Future<void> simpanData() async {
    print('Menyimpan data koleksi perpustakaan...');
    await Future.delayed(Duration(seconds: 2));
    print('Data berhasil disimpan (${_koleksi.length} judul buku).');
  }
}

// Extension kecil bawaan Dart (List.firstOrNull ada di package:collection
// pada versi Dart lama). Untuk jaga kompatibilitas SDK, kita sediakan
// versi manual di sini.
extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
