import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // 🔥 GLOBAL APPBAR WARNA
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),

      title: 'Contoh Navigasi',
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/pantai': (context) =>
            const MenuPage(menuTitle: 'Pantai', icon: Icons.beach_access),
        '/gunung': (context) =>
            const MenuPage(menuTitle: 'Gunung', icon: Icons.terrain),
        '/budaya': (context) =>
            const MenuPage(menuTitle: 'Budaya', icon: Icons.museum),
        '/kuliner': (context) =>
            const MenuPage(menuTitle: 'Kuliner', icon: Icons.restaurant),
      },
    );
  }
}

// ================= HOME =================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        padding: const EdgeInsets.all(20),
        children: [
          buildMenu(context, Icons.beach_access, 'Pantai', '/pantai'),
          buildMenu(context, Icons.terrain, 'Gunung', '/gunung'),
          buildMenu(context, Icons.museum, 'Budaya', '/budaya'),
          buildMenu(context, Icons.restaurant, 'Kuliner', '/kuliner'),
        ],
      ),
    );
  }

  Widget buildMenu(
      BuildContext context, IconData icon, String title, String route) {
    return ElevatedButton.icon(
      onPressed: () {
        Navigator.pushNamed(context, route);
      },
      icon: Icon(icon, size: 30),
      label: Text(title),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.all(20),
      ),
    );
  }
}

// ================= HALAMAN MENU =================
class MenuPage extends StatelessWidget {
  final String menuTitle;
  final IconData icon;

  const MenuPage({
    super.key,
    required this.menuTitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(menuTitle),
      ),
      body: Center(
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(icon),
          label: const Text('Kembali'),
        ),
      ),
    );
  }
}