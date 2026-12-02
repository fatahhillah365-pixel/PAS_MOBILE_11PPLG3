import 'package:get/get.dart';

class Transaksicontroller extends GetxController {
  var Hargamakanan = 0.0.obs;
  var Jumlah = 0.0.obs;
  var totalppn = 0.0.obs;
  var total = 0.0.obs;

  void hitung(double harga, double jumlah, double ppn) {
    double subtotal = harga * jumlah;
    double ppn1 = subtotal * ppn / 100;

    Hargamakanan.value = harga;
    Jumlah.value = jumlah;
    totalppn.value = ppn1;
    total.value = subtotal + ppn1;
  }
}
