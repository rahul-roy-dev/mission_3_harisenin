void main() {
  final teman = <Map<String, String?>>[
    {'nama': 'Budi', 'ultah': '2000-01-15'},
    {'nama': 'Siti', 'ultah': '2005-01-20'},
    {'nama': 'Andi', 'ultah': null},
  ];

  final sekarang = DateTime.now();
  final bulanSekarang = sekarang.month;
  const tahunSekarang = 2026;

  String namaBulan(int bulan) {
    const namaBulanMap = <int, String>{
      1: 'JANUARI',
      2: 'FEBRUARI',
      3: 'MARET',
      4: 'APRIL',
      5: 'MEI',
      6: 'JUNI',
      7: 'JULI',
      8: 'AGUSTUS',
      9: 'SEPTEMBER',
      10: 'OKTOBER',
      11: 'NOVEMBER',
      12: 'DESEMBER',
    };
    return namaBulanMap[bulan] ?? '';
  }

  print('DAFTAR ULANG TAHUN BULAN ${namaBulan(bulanSekarang)}:');

  var nomor = 0;

  for (final data in teman) {
    final nama = data['nama'] ?? '';
    final ultah = data['ultah'];

    if (ultah == null || ultah.isEmpty) {
      print('- Data $nama tidak lengkap, dilewati...');
      continue;
    }

    final tanggalLahir = DateTime.parse(ultah);

    if (tanggalLahir.month != bulanSekarang) {
      continue;
    }

    final umur = tahunSekarang - tanggalLahir.year;
    nomor++;
    print('$nomor. Risers $nama: Wah, lagi ultah nih! Umurnya sekarang $umur tahun.');
  }

  print('------------------------------');
  print('Total ada $nomor teman yang harus kamu hubungi!');
}
