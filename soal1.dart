class Kendaraan {
  void jalan() {
    print("Kendaraan sedang berjalan");
  }
}

// Kode A

// class Mobil extends Kendaraan {
//   void klakson() {
//     print("Mobil membunyikan klakson: Tin tin!");
//   }
// }

// void main() {
//   var k = Kendaraan();
//   k.jalan();
//   var m = Mobil();
//   m.jalan();
//   m.klakson();
// }

//Kode B

// class Motor extends Kendaraan {
//   @override
//   void jalan() {
//     print("Motor melaju di jalan raya");
//   }

//   void bunyiMesin() {
//     print("Motor berbunyi: Brummm!");
//   }
// }

// void main() {
//   var motor = Motor();
//   motor.jalan();
//   motor.bunyiMesin();
// }

//Class tambahan

class Pesawat extends Kendaraan {
  void terbang() => print("Pesawat Bisa Terbang");
}

void main() {
  var pesawat = Pesawat();
  pesawat.jalan();
  pesawat.terbang();
}

/// Penjelasan :
/// 
/// Mobil mewarisi method jalan() dari Kendaraan.
/// Karena tidak ada overriding, maka method jalan() yang dipakai tetap milik Kendaraan.
/// 
/// Motor meng-override method jalan() milik Kendaraan
/// Jadi waktu dipanggil motor.jalan(), yang dieksekusi adalah versi milik Motor, bukan yang dari Kendaraan.