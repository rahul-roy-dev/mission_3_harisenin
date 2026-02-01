// 🎯 MISSION 3: The Forgetful Friend 🎂 Birthday Checker
// 👋 Reviewed by: Code Reviewer - HariSenin Bootcamp

void main() {
  // ✅ BAGUS! Menggunakan List<Map> dengan null safety yang tepat
  // 💡 TIP: Bisa juga pakai class/model untuk struktur data yang lebih jelas
  final teman = <Map<String, String?>>[
    {'nama': 'Budi', 'ultah': '2000-01-15'},
    {'nama': 'Siti', 'ultah': '2005-01-20'},
    {'nama': 'Andi', 'ultah': null}, // ✅ Good! Ada data incomplete untuk testing
  ];

  // ✅ MANTAP! Menggunakan DateTime.now() untuk mendapatkan waktu real-time
  final sekarang = DateTime.now();
  final bulanSekarang = sekarang.month;
  
  // ⚠️ PERHATIAN: Hardcoded tahun 2026 bisa jadi masalah kedepannya
  // 💡 SARAN: Gunakan sekarang.year agar selalu update otomatis
  const tahunSekarang = 2026;

  // ✨ KEREN! Fungsi helper untuk convert bulan ke nama
  // ✅ SOLID: Menggunakan Map untuk mapping yang efisien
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
    // ✅ BAGUS! Ada fallback dengan ?? operator
    return namaBulanMap[bulan] ?? '';
  }

  // ✅ OUTPUT FORMATTING: Header jelas dan informatif
  print('DAFTAR ULANG TAHUN BULAN ${namaBulan(bulanSekarang)}:');

  // ✅ GOOD: Counter nomor untuk urutan output
  var nomor = 0;

  // ✅ PERFECT! Perulangan menggunakan for-in yang clean
  for (final data in teman) {
    // ✅ NULL SAFETY: Handle nama yang null dengan ?? operator
    final nama = data['nama'] ?? '';
    final ultah = data['ultah'];

    // ✅ EXCELLENT! Validasi data lengkap sebelum processing
    // ✅ DEFENSIVE PROGRAMMING: Cek null dan empty string
    if (ultah == null || ultah.isEmpty) {
      print('- Data $nama tidak lengkap, dilewati...');
      continue; // ✅ BAGUS! Pakai continue untuk skip iterasi
    }

    // ⚠️ POTENTIAL RISK: DateTime.parse bisa throw exception jika format salah
    // 💡 IMPROVEMENT: Gunakan DateTime.tryParse() untuk lebih aman
    // 💡 CONTOH: final tanggalLahir = DateTime.tryParse(ultah);
    //            if (tanggalLahir == null) { print('Format tanggal salah'); continue; }
    final tanggalLahir = DateTime.parse(ultah);

    // ✅ LOGIC CORRECT: Filter berdasarkan bulan yang sesuai
    if (tanggalLahir.month != bulanSekarang) {
      continue;
    }

    // ✅ CALCULATION: Hitung umur dengan benar
    // 💡 NOTE: Perhitungan ini sederhana, belum memperhitungkan tanggal lahir vs tanggal hari ini
    // 💡 ADVANCED: Bisa lebih akurat dengan cek apakah hari ulang tahun sudah lewat atau belum
    final umur = tahunSekarang - tanggalLahir.year;
    nomor++;
    
    // ✅ OUTPUT: Format output jelas dan ramah user
    print('$nomor. Risers $nama: Wah, lagi ultah nih! Umurnya sekarang $umur tahun.');
  }

  // ✅ SUMMARY OUTPUT: Memberikan ringkasan yang informatif
  print('------------------------------');
  print('Total ada $nomor teman yang harus kamu hubungi!');
}

// 🎉 OVERALL: Kode sudah bagus untuk level pemula!
// 💪 STRENGTHS: Null safety, defensive programming, clean structure
// 🔥 NEXT LEVEL: Try-catch exception handling, class/model, dynamic year
