import 'package:get/get.dart';
import 'package:pas_mobile_fatah_11pplg3/models/featmodel.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

class Featcontroller extends GetxController {
  RxList<Team> argumentsApi = <Team>[].obs;

  RxString errormessage = ''.obs;
  RxBool isloading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProduk();
  }

  Future<void> fetchProduk() async {
    try {
      isloading.value = true;
      errormessage.value = '';

      final response = await http.get(
        Uri.parse(
          'https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League',
        ),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final hasilApi = PremierLeagueModel.fromJson(data);

        argumentsApi.assignAll(hasilApi.teams);
      } else {
        errormessage.value = 'Gagal mengambil data tim';
      }
    } catch (e) {
      errormessage.value = 'Terjadi kesalahan: $e';
    } finally {
      isloading.value = false;
    }
  }

  void hapusProduk(Team item) {
    argumentsApi.remove(item);
  }
}
