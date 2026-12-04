import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_pas/controller/pas_cart_controller.dart';
import 'package:project_pas/controller/pas_menu_drawer_controller.dart';

class PasMenuDrawerPage extends StatelessWidget {
  PasMenuDrawerPage({super.key});

  final controller = Get.put(PasMenuDrawerController());
  final cart = Get.put(PasCartController());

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
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 12),
              child: IconButton(
                onPressed: () => controller.changeIndex(3),
                icon: Badge(
                  label: Text("${cart.totalItem}"),
                  isLabelVisible: cart.totalItem > 0,
                  child: Icon(Icons.shopping_cart),
                ),
              ),
            ),
          ],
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
            NavigationDrawerDestination(
              icon: Icon(Icons.shopping_cart),
              label: Text("Keranjang"),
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