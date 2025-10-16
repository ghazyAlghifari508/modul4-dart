// Kelas dasar
class KayuProcessor {
  List<int> _tinggiPohon;

  KayuProcessor(this._tinggiPohon);

  // Hitung total kayu hasil potongan
  int hitungPotongan(int batas) {
    int total = 0;
    for (var t in _tinggiPohon) {
      if (t > batas) total += t - batas;
    }
    return total;
  }

  List<int> get tinggiPohon => _tinggiPohon;
}

// Pewarisan + Polimorfisme
class PemotongKayu extends KayuProcessor {
  PemotongKayu(List<int> tinggiPohon) : super(tinggiPohon);

  // Cari batas maksimum menggunakan binary search
  int cariBatas(int kebutuhanKayu) {
    int low = 0;
    int high = tinggiPohon.reduce((a, b) => a > b ? a : b);
    int hasil = -1;

    while (low <= high) {
      int mid = (low + high) ~/ 2;
      int total = hitungPotongan(mid);

      if (total >= kebutuhanKayu) {
        hasil = mid; // masih cukup, coba lebih tinggi
        low = mid + 1;
      } else {
        high = mid - 1;
      }
    }

    return hasil;
  }
}

// Asosiasi: PakRanceher memiliki PemotongKayu
class PakRanceher {
  PemotongKayu pemotong;

  PakRanceher(this.pemotong);

  void bangunKandang(int kebutuhanKayu) {
    int batas = pemotong.cariBatas(kebutuhanKayu);
    print(batas);
  }
}

void main() {
  // Contoh input
  var n = 10;
  var m = 25;
  var tinggi = [4, 2, 9, 9, 5, 3, 6, 7, 2, 10];

  var pemotong = PemotongKayu(tinggi);
  var pakRanceher = PakRanceher(pemotong);

  pakRanceher.bangunKandang(m); // Output: 3
}
