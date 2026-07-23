import '../exceptions/data_tidak_valid_exception.dart';


abstract class Item {
  // Field private (encapsulation)
  String _judul;
  String _penulis;
  int _tahunTerbit;
  double _harga;
  int _stok;

  Item(this._judul, this._penulis, this._tahunTerbit, double harga, int stok)
      : _harga = harga,
        _stok = stok {
    if (_judul.trim().isEmpty) {
      throw DataTidakValidException('Judul buku tidak boleh kosong!');
    }
    if (harga < 0) {
      throw DataTidakValidException('Harga buku tidak boleh negatif!');
    }
    if (stok < 0) {
      throw DataTidakValidException('Stok buku tidak boleh negatif!');
    }
  }

  // ===== Getter =====
  String get judul => _judul;
  String get penulis => _penulis;
  int get tahunTerbit => _tahunTerbit;
  double get harga => _harga;
  int get stok => _stok;

  // ===== Setter dengan validasi =====
  set judul(String value) {
    if (value.trim().isEmpty) {
      throw DataTidakValidException('Judul tidak boleh kosong!');
    }
    _judul = value;
  }

  set harga(double value) {
    if (value < 0) {
      throw DataTidakValidException('Harga tidak boleh negatif!');
    }
    _harga = value;
  }

  set stok(int value) {
    if (value < 0) {
      throw DataTidakValidException('Stok tidak boleh negatif!');
    }
    _stok = value;
  }

  void tampilkanInfo();
  String get kategori;

  @override
  String toString() => '$judul ($tahunTerbit) - $penulis';
}
