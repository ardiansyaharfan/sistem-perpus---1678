String formatRupiah(num value) {
  int nilai = value.round();
  bool negatif = nilai < 0;
  String angka = nilai.abs().toString();

  String hasil = '';
  int hitung = 0;
  for (int i = angka.length - 1; i >= 0; i--) {
    hasil = angka[i] + hasil;
    hitung++;
    if (hitung % 3 == 0 && i != 0) {
      hasil = '.$hasil';
    }
  }

  return '${negatif ? '-' : ''}Rp$hasil';
}
