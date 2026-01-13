void main() {
  String kata = 'Katak';

  final kataKecil = kata.toLowerCase();
  final kataTerbalik = kataKecil.split('').reversed.join();

  final adalahPalindrome = kataKecil == kataTerbalik;

  final vokal = ['a', 'i', 'u', 'e', 'o'];
  var jumlahVokal = 0;

  for (final huruf in kataKecil.split('')) {
    if (vokal.contains(huruf)) {
      jumlahVokal++;
    }
  }

  print('Analisis Kata: "$kata"');
  print('Status Palindrome: ${adalahPalindrome ? 'IYA!' : 'BUKAN!'}');
  print('Jumlah Huruf Vokal: $jumlahVokal');
}
