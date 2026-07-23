// Custom Exception: Error saat cari/pinjam buku karna tidak ketemu judul yang dicari
class BukuTidakDitemukanException implements Exception {
  final String pesan;

  BukuTidakDitemukanException(this.pesan);

  @override
  String toString() => 'BukuTidakDitemukanException: $pesan';
}
