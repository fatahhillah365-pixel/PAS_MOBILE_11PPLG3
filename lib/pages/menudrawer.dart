import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:pas_mobile_fatah_11pplg3/controller/menudrawercontroller.dart';

class Menudrawerpages extends StatelessWidget {
  const Menudrawerpages({super.key});

  @override
  Widget build(BuildContext context) {
    final Menudrawercontroller menuDrawerController = Get.put(
      Menudrawercontroller(),
    );
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: const Text('Menu Drawer'),
          backgroundColor: Colors.orangeAccent,
        ),

        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 106, 218, 233),
                ),
                child: Text('Menu Drawer'),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: const Text('Home'),
                onTap: () {
                  menuDrawerController.changePages(0);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.history),
                title: const Text('feat'),
                onTap: () {
                  menuDrawerController.changePages(1);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.person),
                title: const Text('Profile'),
                onTap: () {
                  menuDrawerController.changePages(2);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
        body: IndexedStack(
          index: menuDrawerController.selectedIndex.value,
          children: menuDrawerController.pages,
        ),
      ),
    );
  }
}
