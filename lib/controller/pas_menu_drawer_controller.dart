import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:project_pas/menu/pas_cart_page.dart';
import 'package:project_pas/menu/pas_feat_page.dart';
import 'package:project_pas/menu/pas_home_page.dart';
import 'package:project_pas/menu/pas_profile.dart';

class PasMenuDrawerController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  List<Widget> listPages = [
    PasHomePage(),
    PasFeatPage(),
    PasProfilePage(),
    PasCartPage(),
  ];
}