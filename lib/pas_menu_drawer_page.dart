import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_pas/controller/pas_menu_drawer_controller.dart';

class PasMenuDrawerPage extends StatelessWidget {
  PasMenuDrawerPage({super.key});

  final controller = Get.put(PasMenuDrawerController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: Text(
            "my mine gw produk",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: Color.fromARGB(255, 141, 154, 204),
        ),

        drawer: NavigationDrawer(
          selectedIndex: controller.selectedIndex.value,

          onDestinationSelected: (index) {
            controller.changeIndex(index);
            Navigator.pop(context);
          },

          children: [
            NavigationDrawerDestination(
              icon: Icon(Icons.home),
              label: Text("Home"),
            ),
            NavigationDrawerDestination(
              icon: Icon(Icons.history),
              label: Text("Feat"),
            ),
            NavigationDrawerDestination(
              icon: Icon(Icons.person), 
              label: Text("Profile"),
            ),
            
          ],
        ),

        body: IndexedStack(
          index: controller.selectedIndex.value,
          children: controller.listPages,
        ),
      ),
    );
  }
}
