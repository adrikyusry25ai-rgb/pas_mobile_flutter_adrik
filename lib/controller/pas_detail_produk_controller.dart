import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class PasDetailProdukController extends GetxController {
  late String namaMakanan;
  late int harga;
  late String image;
  late double Rating;
  late String deskripsi;

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    namaMakanan = arguments['namaMakanan'];
    harga = arguments['harga'];
    image = arguments['image'];
    Rating = arguments['Rating'];
    deskripsi = arguments['deskripsi'];
  }

  // Persentase diskon berdasarkan subtotal
  double hitungDiskonPersen(double subtotal) {
    if (subtotal > 1000000) {
      return 0.04;
    } else if (subtotal > 750000) {
      return 0.03;
    } else if (subtotal >= 500000) {
      return 0.02;
    }
    return 0;
  }

  String format(double nilai) {
    return nilai.round().toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (m) => '.',
    );
  }

  Widget baris(String label, String nilai,
    {bool tebal = false, Color? warna}) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 3),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: tebal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          nilai,
          style: TextStyle(
            fontWeight: tebal ? FontWeight.bold : FontWeight.normal,
            color: warna,
          ),
        ),
      ],
    ),
  );
}

  void bayar(int jumlah) {
    double subtotal = (harga * jumlah).toDouble();
    double ppn = subtotal * 0.05;
    double diskonPersen = hitungDiskonPersen(subtotal);
    double diskon = subtotal * diskonPersen;
    double total = subtotal + ppn - diskon;

    Get.dialog(
  Dialog(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),
    child: Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Ikon atas
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.green.shade50,
            child: Icon(Icons.receipt_long, color: Colors.green, size: 30),
          ),
          SizedBox(height: 12),
          Text(
            "Rincian Pembayaran",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 4),
          Text(
            namaMakanan,
            style: TextStyle(color: Colors.grey.shade600),
          ),
          SizedBox(height: 16),

          // Rincian
          Container(
            padding: EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                baris("Subtotal", "Rp ${format(subtotal)}"),
                baris("PPN 5%", "Rp ${format(ppn)}"),
                baris(
                  "Diskon ${(diskonPersen * 100).toStringAsFixed(0)}%",
                  "-Rp ${format(diskon)}",
                  warna: Colors.green,
                ),
              ],
            ),
          ),
          SizedBox(height: 12),

          // Total
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total Bayar",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Rp ${format(total)}",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),

          // Tombol
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => Get.back(),
              child: Text("OK"),
            ),
          ),
        ],
      ),
    ),
  ),
);
  }
}