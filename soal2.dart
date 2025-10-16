class RekeningBank {
  double _saldo = 0;
  void setor(double jumlah) {
    if (jumlah > 0) {
      _saldo += jumlah;
      print("Berhasil setor: $jumlah");
    } else {
      print("Setor tidak bisa negatif atau 0");
    }
  }

  void tarik(double jumlah) {
    if (_saldo >= jumlah) {
      _saldo -= jumlah;
      print("Berhasil tarik: $jumlah");
    } else {
      print("Saldo tidak cukup!");
    }
  }

  double get saldo => _saldo;
}

void main() {
  var r = RekeningBank();
  r.setor(1000);
  print("Saldo: ${r.saldo}");
  r.tarik(500);
  print("Saldo: ${r.saldo}");
}

///Penjelasan : 
/// Enkapsulasi = menyembunyikan data dari akses langsung luar class, dan hanya bisa diubah lewat method tertentu.
/// Melindungi data dari perubahan sembarangan dan membuat kode lebih aman serta terstruktur.