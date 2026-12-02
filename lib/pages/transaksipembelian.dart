import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_fatah_11pplg3/controller/featcontroller.dart';
import 'package:pas_mobile_fatah_11pplg3/controller/transaksicontroller.dart';

class Transaksipembelian extends StatelessWidget {
  Transaksipembelian({super.key});
  final controller = Get.put(Transaksicontroller());
  final TextEditingController txtjumlah = TextEditingController();

  final data = Get.arguments;

  @override
  Widget build(BuildContext context) {
    double Harga = double.parse(
      data["Harga"].replaceAll("Rp", "").replaceAll(".", ""),
    );
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 233, 233, 233),
      appBar: AppBar(
        title: const Text("Transaksi"),
        backgroundColor: Colors.blue,
        foregroundColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              color: const Color.fromARGB(255, 84, 175, 72),
              margin: const EdgeInsets.all(15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Image.asset(
                        data["Gambar"],
                        height: 200,
                        fit: BoxFit.contain,
                      ),
                    ),

                    const SizedBox(height: 10),
                    Text(
                      data["Nama Makanan"],
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(data["Deskripsi"]),
                    const SizedBox(height: 8),
                    Text(
                      data["Harga"],
                      style: const TextStyle(
                        color: Color.fromARGB(255, 255, 255, 255),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: txtjumlah,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: "Masukkan jumlah",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            const Text("PPN 5%"),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (txtjumlah.text.isEmpty ||
                      double.tryParse(txtjumlah.text) == null) {
                    Get.snackbar("Error", "Masukkan jumlah dengan benar");
                    return;
                  }

                  controller.hitung(Harga, double.parse(txtjumlah.text), 5);

                  Get.dialog(
                    AlertDialog(
                      title: const Text("Hasil Transaksi"),
                      content: Obx(
                        () => Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Harga Makanan: Rp ${controller.Hargamakanan.value.toStringAsFixed(0)}",
                            ),
                            Text(
                              "Jumlah Makanan: ${controller.Jumlah.value.toStringAsFixed(0)}",
                            ),
                            Text(
                              "PPN 5%: Rp ${controller.totalppn.value.toStringAsFixed(0)}",
                            ),
                            const Divider(),
                            Text(
                              "Total: Rp ${controller.total.value.toStringAsFixed(0)}",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      actions: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            Get.back();
                          },
                          child: const Text("Tutup"),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text("Hitung"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
