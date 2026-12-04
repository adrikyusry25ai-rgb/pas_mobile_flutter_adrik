import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_pas/models/cart_item_model.dart';

class PasCartController extends GetxController {
  var items = <CartItem>[].obs;

  // ---------- Kelola keranjang ----------
  void tambah(String nama, int harga, String image, int jumlah) {
    final index = items.indexWhere((e) => e.namaMakanan == nama);
    if (index >= 0) {
      items[index].jumlah += jumlah;
      items.refresh();
    } else {
      items.add(CartItem(
        namaMakanan: nama,
        harga: harga,
        image: image,
        jumlah: jumlah,
      ));
    }
    Get.snackbar("Keranjang", "$nama ditambahkan");
  }

  void tambahJumlah(int i) {
    items[i].jumlah++;
    items.refresh();
  }

  void kurangJumlah(int i) {
    if (items[i].jumlah > 1) {
      items[i].jumlah--;
      items.refresh();
    } else {
      items.removeAt(i);
    }
  }

  void hapus(int i) => items.removeAt(i);

  // ---------- Perhitungan ----------
  int get subtotal => items.fold(0, (sum, e) => sum + e.subtotal);
  int get totalItem => items.fold(0, (sum, e) => sum + e.jumlah);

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

  double get ppn => subtotal * 0.05;
  double get diskonPersen => hitungDiskonPersen(subtotal.toDouble());
  double get diskon => subtotal * diskonPersen;
  double get total => subtotal + ppn - diskon;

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
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: tebal ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          SizedBox(width: 8),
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

  // ---------- Checkout ----------
  void checkout() {
    if (items.isEmpty) {
      Get.snackbar("Keranjang kosong", "Tambahkan produk dulu");
      return;
    }

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: 560),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.green.shade50,
                  child:
                      Icon(Icons.receipt_long, color: Colors.green, size: 30),
                ),
                SizedBox(height: 12),
                Text(
                  "Rincian Pembayaran",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),

                // Daftar item
                Container(
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      for (final e in items)
                        baris(
                          "${e.namaMakanan} x${e.jumlah}",
                          "Rp ${format(e.subtotal.toDouble())}",
                        ),
                    ],
                  ),
                ),
                SizedBox(height: 12),

                // Subtotal, PPN, Diskon
                Container(
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      baris("Subtotal", "Rp ${format(subtotal.toDouble())}"),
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
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Get.back(),
                        child: Text("Batal"),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          items.clear();
                          Get.back();
                          Get.snackbar("Berhasil", "Pembayaran berhasil");
                        },
                        child: Text("Bayar"),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}