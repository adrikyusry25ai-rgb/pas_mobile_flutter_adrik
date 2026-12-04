class CartItem {
  final String namaMakanan;
  final int harga;
  final String image;
  int jumlah;

  CartItem({
    required this.namaMakanan,
    required this.harga,
    required this.image,
    this.jumlah = 1,
  });

  int get subtotal => harga * jumlah;
}