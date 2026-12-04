import 'package:get/get.dart';
import 'package:project_pas/models/pas_produk_model.dart';

class PasListProdukController extends GetxController {
  List<PasProdukModel> listProduk = [
    PasProdukModel(
      namaMakanan: "Nasi Goreng Spesial",
      harga: 25000.00,
      image: "asset/images/nasgor.jpg",
      Rating: 4.5,
      deskripsi: "Nasi goreng bumbu rempah dengan telur mata sapi,ayam suwir, dan kerupuk."
    ),
    PasProdukModel(
      namaMakanan: "Ayam Bakar Madu",
      harga: 30000.00,
      image: "asset/images/amad.jpg",
      Rating: 4.2,
      deskripsi: "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan"
    ),
    PasProdukModel(
      namaMakanan: "Sate Ayam Madura",
      harga: 28000.00,
      image: "asset/images/sayam.jpg",
      Rating: 4.3,
      deskripsi: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental."

    ),
    PasProdukModel(
      namaMakanan: "Mie Ayam Bakso",
      harga: 20000.00,
      image: "asset/images/mieso.jpg",
      Rating: 4.6,
      deskripsi: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi."

    ),
    PasProdukModel(
      namaMakanan: "Es Teh Manis Jumbo",
      harga: 8000.00,
      image: "asset/images/esteh1.jpg",
      Rating: 4.8,
      deskripsi: "Minuman teh melati segar dengan gula asli dan es batu kristal."

    ),
  ];
}