import 'package:flutter/material.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy list order dengan tipe jelas
    final List<Map<String, dynamic>> orders = [
      {"produk": "Tomat", "jumlah": 5, "status": "pending"},
      {"produk": "Cabai", "jumlah": 2, "status": "selesai"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Order Saya")),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          final produk = order['produk']?.toString() ?? "-";
          final jumlah = order['jumlah']?.toString() ?? "0";
          final status = order['status']?.toString() ?? "-";

          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(produk),
              subtitle: Text("Jumlah: $jumlah - Status: $status"),
              trailing: const Icon(Icons.shopping_cart),
            ),
          );
        },
      ),
    );
  }
}
