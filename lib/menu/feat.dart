import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_fatah_11pplg3/controller/featcontroller.dart';

class Feat extends StatelessWidget {
  const Feat({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Featcontroller());

    return Scaffold(
      appBar: AppBar(title: const Text('Premier League Teams')),
      body: Obx(() {
        if (controller.isloading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.errormessage.value.isNotEmpty) {
          return Center(child: Text(controller.errormessage.value));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.argumentsApi.length,
          itemBuilder: (context, index) {
            final team = controller.argumentsApi[index];

            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Image.network(team.strBadge, width: 50, height: 50),
                title: Text(
                  team.strTeam,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(team.strStadium),
              ),
            );
          },
        );
      }),
    );
  }
}
