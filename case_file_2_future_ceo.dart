// 🎯 MISSION 3: Future CEO 💼 Banking System
// 👋 Reviewed by: Code Reviewer - HariSenin Bootcamp

// ✨ EXCELLENT! Menggunakan OOP dengan class - ini best practice!
// 💪 SOLID FOUNDATION: Class structure yang clean dan mudah dipahami
class BankAccount {
  // ✅ IMMUTABLE: Menggunakan final untuk data yang tidak berubah - BAGUS!
  final String namaPemilik;
  
  // ✅ MUTABLE: double untuk saldo yang bisa berubah - tepat!
  double saldo;

  // ✅ CONSTRUCTOR: Named parameters dengan required - modern Dart style!
  // 💡 TIP: Bisa tambahkan validasi di constructor (saldo minimal, nama tidak kosong)
  BankAccount({required this.namaPemilik, required this.saldo});

  // ✅ METHOD SETOR: Logic sederhana dan jelas
  // 💡 IMPROVEMENT: Bisa tambahkan validasi jumlah > 0
  void setor(double jumlah) {
    // ⚠️ MISSING VALIDATION: Tidak cek apakah jumlah > 0
    // 💡 SARAN: Tambahkan if (jumlah <= 0) { print('Jumlah harus lebih dari 0'); return; }
    saldo += jumlah;
    
    // ✅ OUTPUT FORMATTING: Format currency dengan toStringAsFixed
    print('Setor tunai: Rp ${jumlah.toStringAsFixed(1)} -> Sukses!');
  }

  // ✅ METHOD TARIK: Logic dengan conditional yang tepat!
  // 💪 DEFENSIVE PROGRAMMING: Ada validasi saldo cukup atau tidak
  void tarik(double jumlah) {
    // ✅ VALIDATION: Cek saldo mencukupi - PERFECT!
    // ⚠️ EDGE CASE: Bagaimana jika jumlah == saldo? Saat ini akan sukses dan saldo jadi 0
    // 💡 NOTE: Ini sebenarnya OK, tapi beberapa bank punya saldo minimal
    if (jumlah > saldo) {
      // ✅ ERROR HANDLING: Hitung dan tampilkan kekurangan - user friendly!
      final kekurangan = jumlah - saldo;
      print('GAGAL: Maaf, saldo kamu kurang Rp ${kekurangan.toStringAsFixed(1)} lagi nih!');
      return; // ✅ EARLY RETURN: Clean exit dari fungsi
    }

    // ✅ TRANSACTION: Kurangi saldo dan berikan feedback
    saldo -= jumlah;
    // ✅ INFORMATIVE OUTPUT: Tampilkan saldo tersisa - bagus!
    print('Tarik tunai: Rp ${jumlah.toStringAsFixed(1)} -> Sukses! Saldo tersisa: Rp ${saldo.toStringAsFixed(1)}');
    
    // 💡 ADVANCED: Bisa return boolean (true/false) untuk indikasi sukses/gagal
    // 💡 FUTURE: Tambahkan transaction history dengan List<Map>
  }
}

// ✅ MAIN FUNCTION: Demo penggunaan class yang jelas
void main() {
  // ✅ INSTANTIATION: Membuat object dengan data yang jelas
  // 💡 FUN FACT: Pakai nama superhero, kreatif! 🦸‍♂️
  final akun = BankAccount(namaPemilik: 'MR STARK', saldo: 1000000.0);

  // ✅ WELCOME MESSAGE: User-friendly greeting
  print('Halo ${akun.namaPemilik}!');
  print('Saldo awal: Rp ${akun.saldo.toStringAsFixed(1)}');

  // ✅ TEST SETOR: Menguji fungsi setor
  akun.setor(500000.0);
  print('Saldo sekarang: Rp ${akun.saldo.toStringAsFixed(1)}');

  // ✅ TEST TARIK GAGAL: Menguji edge case penarikan melebihi saldo - SMART!
  // 💪 GOOD TESTING: Ini menunjukkan kamu paham testing edge cases
  akun.tarik(2000000.0);
  
  // 💡 SUGGESTION: Tambahkan juga test case tarik yang sukses untuk demo lengkap
  // 💡 CONTOH: akun.tarik(500000.0); // Ini akan sukses
}

// 🎉 OVERALL: Kode sangat bagus! OOP implementation yang solid!
// 💪 STRENGTHS: Class structure, validation, error handling, clear naming
// 🔥 NEXT LEVEL: Input validation (negative amount), transaction history, getter/setter
