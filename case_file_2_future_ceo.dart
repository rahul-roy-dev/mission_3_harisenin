class BankAccount {
  final String namaPemilik;
  double saldo;

  BankAccount({required this.namaPemilik, required this.saldo});

  void setor(double jumlah) {
    saldo += jumlah;
    print('Setor tunai: Rp ${jumlah.toStringAsFixed(1)} -> Sukses!');
  }

  void tarik(double jumlah) {
    if (jumlah > saldo) {
      final kekurangan = jumlah - saldo;
      print('GAGAL: Maaf, saldo kamu kurang Rp ${kekurangan.toStringAsFixed(1)} lagi nih!');
      return;
    }

    saldo -= jumlah;
    print('Tarik tunai: Rp ${jumlah.toStringAsFixed(1)} -> Sukses! Saldo tersisa: Rp ${saldo.toStringAsFixed(1)}');
  }
}

void main() {
  final akun = BankAccount(namaPemilik: 'MR STARK', saldo: 1000000.0);

  print('Halo ${akun.namaPemilik}!');
  print('Saldo awal: Rp ${akun.saldo.toStringAsFixed(1)}');

  akun.setor(500000.0);
  print('Saldo sekarang: Rp ${akun.saldo.toStringAsFixed(1)}');

  akun.tarik(2000000.0);
}
