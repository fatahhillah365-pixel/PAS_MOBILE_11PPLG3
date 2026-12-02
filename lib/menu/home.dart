import 'package:get/get_instance/get_instance.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:pas_mobile_fatah_11pplg3/Routes.dart';
import 'package:pas_mobile_fatah_11pplg3/controller/produkcontroller.dart';
import 'package:pas_mobile_fatah_11pplg3/models/produkmodel.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final controller = Get.put(listproduk());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 222, 245, 221),
      appBar: AppBar(
        title: Text("HOME", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Color.fromARGB(255, 110, 158, 248),
      ),
      body: Container(
        margin: EdgeInsets.all(15),
        child: Obx(
          () => RefreshIndicator(
            triggerMode: RefreshIndicatorTriggerMode.anywhere,
            edgeOffset: 0,
            backgroundColor: Colors.blue,
            color: Colors.white,
            displacement: 30,
            onRefresh: () async {
              await Future.delayed(Duration(seconds: 1));
              controller.produk.assignAll(controller.dataawal);
            },
            child: ListView.builder(
              physics: AlwaysScrollableScrollPhysics(),
              itemCount: controller.produk.length,
              itemBuilder: (context, index) {
                final produk = controller.produk[index];

                Offset tapPosisi = Offset.zero;

                return InkWell(
                  onTapDown: (detail) {
                    tapPosisi = detail.globalPosition;
                  },
                  onLongPress: () {
                    showMenu(
                      context: context,
                      position: RelativeRect.fromLTRB(
                        tapPosisi.dx,
                        tapPosisi.dy,
                        tapPosisi.dx,
                        tapPosisi.dy,
                      ),
                      items: [
                        PopupMenuItem(
                          child: const Text("Lihat detail"),
                          onTap: () {
                            Get.toNamed(
                              Routes.transaksi,
                              arguments: {
                                "no": produk.no,
                                "nama makanan": produk.namamakanan,
                                "harga": produk.harga,
                                "deskripsi": produk.deskripsi,
                              },
                            );
                          },
                        ),
                      ],
                    );
                  },
                  onTap: () {
                    Get.toNamed(
                      Routes.transaksi,
                      arguments: {
                        "Nomor": produk.no,
                        "Nama Makanan": produk.namamakanan,
                        "Harga": produk.harga,
                        "Deskripsi": produk.deskripsi,
                        "Gambar": produk.Gambar,
                      },
                    );
                  },
                  child: Card(
                    color: const Color.fromARGB(255, 134, 148, 136),
                    margin: EdgeInsets.all(5),
                    child: Padding(
                      padding: EdgeInsets.all(15),
                      child: ListTile(
                        leading: Image.asset(
                          produk.Gambar,
                          width: 110,
                          height: 120,
                          fit: BoxFit.contain,
                        ),
                        title: Text(
                          produk.namamakanan,
                          style: TextStyle(
                            color: const Color.fromARGB(255, 39, 3, 244),
                            fontSize: 20,
                          ),
                        ),
                        subtitle: Text(
                          produk.harga,
                          style: TextStyle(fontSize: 15),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
