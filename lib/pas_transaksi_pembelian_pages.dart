import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_pas/controller/pas_cart_controller.dart';
import 'package:project_pas/controller/pas_detail_produk_controller.dart';

class PasTransaksiPembelian extends StatelessWidget {
  PasTransaksiPembelian({super.key});

  final controller = Get.put(PasDetailProdukController());
  final cart = Get.put(PasCartController());
  final jumlahController = TextEditingController();

  // Ambil jumlah dari input, null kalau tidak valid
  int? _ambilJumlah() {
    final jumlah = int.tryParse(jumlahController.text) ?? 0;
    if (jumlah <= 0) {
      Get.snackbar("Error", "Isi jumlah dulu");
      return null;
    }
    return jumlah;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 135, 183, 193),
      appBar: AppBar(
        title: Text("PAS", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 280,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 244, 243, 243),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.network(controller.image, fit: BoxFit.contain),
            ),
            SizedBox(height: 16),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 190, 225, 254),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.namaMakanan,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.amber.shade50,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 18),
                            SizedBox(width: 4),
                            Text(
                              "${controller.Rating}",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 14),
                  Text(
                    "Rp ${controller.format(controller.harga.toDouble())}",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Deskripsi",
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    controller.deskripsi,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 16),

                  // Input jumlah
                  TextField(
                    controller: jumlahController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Jumlah",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),

                  // Tambah ke keranjang
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: Icon(Icons.add_shopping_cart),
                      label: Text("Tambah ke Keranjang"),
                      onPressed: () {
                        final jumlah = _ambilJumlah();
                        if (jumlah == null) return;
                        cart.tambah(
                          controller.namaMakanan,
                          controller.harga,
                          controller.image,
                          jumlah,
                        );
                        jumlahController.clear();
                      },
                    ),
                  ),
                  SizedBox(height: 8),

                  // Beli sekarang (tanpa keranjang)
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        final jumlah = _ambilJumlah();
                        if (jumlah == null) return;
                        controller.bayar(jumlah);
                      },
                      child: Text("Beli Sekarang"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}