// 🎯 MISSION 3: The Word Detective 🔍 Palindrome & Vokal Checker
// 👋 Reviewed by: Code Reviewer - HariSenin Bootcamp

void main() {
  // ✅ TEST DATA: Kata yang sudah pasti palindrome - smart choice!
  // 💡 TIP: Coba test juga dengan non-palindrome untuk demo lengkap
  String kata = 'Katak';

  // ✅ NORMALIZATION: Convert ke lowercase untuk case-insensitive check - BAGUS!
  // 💪 BEST PRACTICE: Ini penting agar 'Katak' dan 'katak' sama-sama valid
  final kataKecil = kata.toLowerCase();
  
  // ✨ EXCELLENT! String manipulation dengan split, reversed, join - clean & efficient!
  // 💡 CARA LAIN: kataKecil.split('').reversed.join('') atau kataKecil.split('').reversed.toString()
  final kataTerbalik = kataKecil.split('').reversed.join();

  // ✅ COMPARISON: Perbandingan langsung untuk cek palindrome - perfect!
  // 💪 CONCISE: Langsung assign hasil boolean, tidak pakai if-else - modern style!
  final adalahPalindrome = kataKecil == kataTerbalik;

  // ✅ REFERENCE DATA: List huruf vokal untuk pengecekan
  // 💡 OPTIMIZATION: Bisa pakai Set<String> instead of List untuk lookup lebih cepat
  // 💡 CONTOH: final vokal = {'a', 'i', 'u', 'e', 'o'}; // Set lebih efisien untuk .contains()
  final vokal = ['a', 'i', 'u', 'e', 'o'];
  
  // ✅ COUNTER: Variable untuk menghitung jumlah vokal
  var jumlahVokal = 0;

  // ✅ ITERATION: Loop setiap huruf dalam kata - clean approach!
  // 💪 FUNCTIONAL: Menggunakan split('') untuk convert string ke list characters
  for (final huruf in kataKecil.split('')) {
    // ✅ VALIDATION: Cek apakah huruf ada di list vokal
    // 💡 PERFORMANCE NOTE: contains() di List adalah O(n), di Set adalah O(1)
    if (vokal.contains(huruf)) {
      jumlahVokal++; // ✅ INCREMENT: Tambah counter
    }
  }

  // ✅ OUTPUT SECTION: Menampilkan hasil analisis dengan format yang jelas
  print('Analisis Kata: "$kata"');
  
  // ✅ CONDITIONAL OUTPUT: Menggunakan ternary operator - concise & readable!
  // 💪 MODERN DART: Ini lebih clean daripada if-else untuk simple condition
  print('Status Palindrome: ${adalahPalindrome ? 'IYA!' : 'BUKAN!'}');
  
  // ✅ RESULT: Tampilkan jumlah vokal yang ditemukan
  print('Jumlah Huruf Vokal: $jumlahVokal');
  
  // 💡 ENHANCEMENT IDEA: Bisa tambahkan info huruf vokal apa saja yang ditemukan
  // 💡 CONTOH: List<String> vokalDitemukan = [];
  //            ... dalam loop: if (vokal.contains(huruf)) vokalDitemukan.add(huruf);
  //            print('Vokal ditemukan: ${vokalDitemukan.join(", ")}');
}

// 🎉 OVERALL: Kode sangat bersih dan efisien!
// 💪 STRENGTHS: String manipulation, functional programming style, clean logic
// 🔥 NEXT LEVEL: Set vs List optimization, additional analysis features, function extraction
