// Custom Exception: Error saat data buku yang dimasukkan tidak valid
class DataTidakValidException implements Exception {
  final String pesan;

  DataTidakValidException(this.pesan);

  @override
  String toString() => 'DataTidakValidException: $pesan';
}
