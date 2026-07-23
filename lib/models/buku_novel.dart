import 'item.dart';
import '../utils/formatter.dart';

// Turunan Item khusus buku fiksi/novel.
class BukuNovel extends Item {
  String genre; 

  BukuNovel(String judul, String penulis, int tahunTerbit, double harga,
      int stok, this.genre)
      : super(judul, penulis, tahunTerbit, harga, stok);

  @override
  String get kategori => 'Novel';

  @override
  void tampilkanInfo() {
    print('[Novel] $judul ($tahunTerbit) - $penulis');
    print('    Genre: $genre | Harga: ${formatRupiah(harga)} | Stok: $stok');
  }
}
