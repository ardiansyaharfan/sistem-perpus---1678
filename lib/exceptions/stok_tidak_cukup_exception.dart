// Custom Exception: Error saat coba pinjam buku - krna stok 0
class StokTidakCukupException implements Exception {
  final String pesan;

  StokTidakCukupException(this.pesan);

  @override
  String toString() => 'StokTidakCukupException: $pesan';
}
