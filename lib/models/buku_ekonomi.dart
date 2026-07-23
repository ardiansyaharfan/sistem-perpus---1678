import 'item.dart';
import '../utils/formatter.dart';

// Turunan Item khusus buku-buku ekonomi/finansial,
class BukuEkonomi extends Item {
  String levelKesulitan; 

  BukuEkonomi(String judul, String penulis, int tahunTerbit, double harga,
      int stok, this.levelKesulitan)
      : super(judul, penulis, tahunTerbit, harga, stok);

  @override
  String get kategori => 'Ekonomi';

  @override
  void tampilkanInfo() {
    print('[Ekonomi] $judul ($tahunTerbit) - $penulis');
    print('    Level: $levelKesulitan | Harga: ${formatRupiah(harga)} | Stok: $stok');
  }
}
