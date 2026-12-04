import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_pas/controller/pas_cart_controller.dart';

class PasCartPage extends StatelessWidget {
  PasCartPage({super.key});

  final cart = Get.put(PasCartController());

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color.fromARGB(255, 135, 183, 193),
      child: Obx(() {
        if (cart.items.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shopping_cart_outlined,
                    size: 80, color: Colors.white),
                SizedBox(height: 12),
                Text(
                  "Keranjang kosong",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(12),
                itemCount: cart.items.length,
                itemBuilder: (context, index) {
                  final item = cart.items[index];
                  return Card(
                    margin: EdgeInsets.only(bottom: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              item.image,
                              width: 70,
                              height: 70,
                              fit: BoxFit.contain,
                              errorBuilder: (c, e, s) =>
                                  Icon(Icons.image_not_supported, size: 50),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.namaMakanan,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  "Rp ${cart.format(item.harga.toDouble())}",
                                ),
                                Row(
                                  children: [
                                    IconButton(
                                      visualDensity: VisualDensity.compact,
                                      icon: Icon(Icons.remove_circle_outline),
                                      onPressed: () =>
                                          cart.kurangJumlah(index),
                                    ),
                                    Text(
                                      "${item.jumlah}",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    IconButton(
                                      visualDensity: VisualDensity.compact,
                                      icon: Icon(Icons.add_circle_outline),
                                      onPressed: () =>
                                          cart.tambahJumlah(index),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () => cart.hapus(index),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Ringkasan + tombol checkout
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  cart.baris(
                      "Subtotal", "Rp ${cart.format(cart.subtotal.toDouble())}"),
                  cart.baris("PPN 5%", "Rp ${cart.format(cart.ppn)}"),
                  cart.baris(
                    "Diskon ${(cart.diskonPersen * 100).toStringAsFixed(0)}%",
                    "-Rp ${cart.format(cart.diskon)}",
                    warna: Colors.green,
                  ),
                  Divider(),
                  cart.baris(
                    "Total Bayar",
                    "Rp ${cart.format(cart.total)}",
                    tebal: true,
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: cart.checkout,
                      child: Text("Checkout (${cart.totalItem} item)"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}