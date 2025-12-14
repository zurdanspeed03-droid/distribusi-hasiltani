import 'package:flutter/material.dart';

class DashboardPembeli extends StatelessWidget {
  final String email;
  final String role;

  const DashboardPembeli({super.key, required this.email, this.role = 'Pembeli'});

  @override
  Widget build(BuildContext context) {
    final orders = [
      {"name": "Tomat 5 kg", "status": "Selesai", "icon": Icons.shopping_cart, "color": Colors.green},
      {"name": "Cabai 3 kg", "status": "Diproses", "icon": Icons.shopping_cart, "color": Colors.orange},
      {"name": "Terong 2 kg", "status": "Dikirim", "icon": Icons.shopping_cart, "color": Colors.blue},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard Pembeli"),
        backgroundColor: Colors.green[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Selamat datang, $role!",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Card(
              color: Colors.green[50],
              child: ListTile(
                leading: const Icon(Icons.email, color: Colors.green),
                title: const Text("Email"),
                subtitle: Text(email),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "Pesanan Terbaru:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  final order = orders[index];
                  return AnimatedContainer(
                    duration: Duration(milliseconds: 300 + index * 100),
                    curve: Curves.easeInOut,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: (order['color'] as Color).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(2, 2)),
                      ],
                    ),
                    child: ListTile(
                      leading: Icon(order['icon'] as IconData, color: order['color'] as Color),
                      title: Text(order['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text("Status: ${order['status']}"),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
