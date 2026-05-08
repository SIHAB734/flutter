import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aie Nawan - Dashboard',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Aie Nawan - Dashboard'),
        ),
        body: GridView.count(
          crossAxisCount: 2,
          children: const [
            MenuCard(
              color: Colors.blue,
              icon: Icons.shopping_cart,
              title: 'Belanja',
            ),
            MenuCard(
              color: Colors.green,
              icon: Icons.payment,
              title: 'Pembayaran',
            ),
            MenuCard(
              color: Colors.yellow,
              icon: Icons.dashboard,
              title: 'Dashboard',
            ),
            MenuCard(
              color: Colors.red,
              icon: Icons.settings,
              title: 'Pengaturan',
            ),
          ],
        ),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String title;

  const MenuCard({
    super.key,
    required this.color,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      child: InkWell(
        onTap: () {
          // aksi saat ditekan
        },
        splashColor: Colors.white.withAlpha(30),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 70,
                color: Colors.white,
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}