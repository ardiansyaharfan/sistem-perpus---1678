import 'item.dart';
import '../utils/formatter.dart';

// Turunan Item khusus buku keagamaan.
class BukuAgama extends Item {
  String agama; 

  BukuAgama(String judul, String penulis, int tahunTerbit, double harga,
      int stok, this.agama)
      : super(judul, penulis, tahunTerbit, harga, stok);

  @override
  String get kategori => 'Agama';

  @override
  void tampilkanInfo() {
    print('[Agama] $judul ($tahunTerbit) - $penulis');
    print('    Kategori Agama: $agama | Harga: ${formatRupiah(harga)} | Stok: $stok');
  }
}
