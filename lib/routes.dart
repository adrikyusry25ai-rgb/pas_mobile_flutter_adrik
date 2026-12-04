import 'package:get/get.dart';
import 'package:project_pas/menu/pas_cart_page.dart';
import 'package:project_pas/menu/pas_feat_page.dart';
import 'package:project_pas/menu/pas_home_page.dart';
import 'package:project_pas/menu/pas_profile.dart';
import 'package:project_pas/pas_login_page.dart';
import 'package:project_pas/pas_main_menu.dart';
import 'package:project_pas/pas_menu_drawer_page.dart';
import 'package:project_pas/pas_transaksi_pembelian_pages.dart';

class Routes {
  static const String pasloginPage = '/pasloginPage';
  static const String pasMainMenu = '/pasMainMenu';
  static const String pasMenuDrawerpage = '/pasMenuDrawerpage';
  static const String pasHome = '/pasHome';
  static const String pasFeat = '/pasFeat';
  static const String pasProfile = '/pasProfile';
  static const String pasCart = '/pasCart';
  static const String pastransaksipembelian = '/pastransaksipembelian';

  static final myPages = [
    GetPage(name: pasloginPage, page: () => PasLoginPage()),
    GetPage(name: pasMainMenu, page: () => PasMainMenu()),
    GetPage(name: pasMenuDrawerpage, page: () => PasMenuDrawerPage()),
    GetPage(name: pasHome, page: () => PasHomePage()),
    GetPage(name: pasFeat, page: () => PasFeatPage()),
    GetPage(name: pasProfile, page: () => PasProfilePage()),
    GetPage(name: pasCart, page: () => PasCartPage()),
    GetPage(name: pastransaksipembelian, page: () => PasTransaksiPembelian()),
  ];
}