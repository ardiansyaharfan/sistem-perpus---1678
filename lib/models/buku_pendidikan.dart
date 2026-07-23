import 'item.dart';
import '../utils/formatter.dart';

// Turunan Item khusus buku pendidikan/pelajaran,
class BukuPendidikan extends Item {
  String mataPelajaran;

  BukuPendidikan(String judul, String penulis, int tahunTerbit, double harga,
      int stok, this.mataPelajaran)
      : super(judul, penulis, tahunTerbit, harga, stok);

  @override
  String get kategori => 'Pendidikan';

  @override
  void tampilkanInfo() {
    print('[Pendidikan] $judul ($tahunTerbit) - $penulis');
    print('    Mata Pelajaran: $mataPelajaran | Harga: ${formatRupiah(harga)} | Stok: $stok');
  }
}
