import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedMenu = 0;

  final List<Widget> pages = const [
    BerandaPage(),
    TentangPage(),
    HubungiPage(),
    GaleriPage(),
  ];

  final List<String> titles = [
    "Beranda",
    "Tentang Kami",
    "Hubungi Kami",
    "Galeri"
  ];

  void selectMenu(int index) {
    setState(() {
      selectedMenu = index;
    });
    Navigator.pop(context); // tutup drawer
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[selectedMenu]),
        backgroundColor: Colors.blue,
      ),

      drawer: Drawer(
        child: Column(
          children: [
            // HEADER DRAWER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue, Colors.lightBlueAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Menu",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // MENU
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Beranda"),
              selected: selectedMenu == 0,
              onTap: () => selectMenu(0),
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("Tentang Kami"),
              selected: selectedMenu == 1,
              onTap: () => selectMenu(1),
            ),
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text("Hubungi Kami"),
              selected: selectedMenu == 2,
              onTap: () => selectMenu(2),
            ),
            ListTile(
              leading: const Icon(Icons.image),
              title: const Text("Galeri"),
              selected: selectedMenu == 3,
              onTap: () => selectMenu(3),
            ),
          ],
        ),
      ),

      body: pages[selectedMenu],
    );
  }
}

//
// ===== HALAMAN =====
//

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Beranda",
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}

class TentangPage extends StatelessWidget {
  const TentangPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Tentang Kami",
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}

class HubungiPage extends StatelessWidget {
  const HubungiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Hubungi Kami",
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}

class GaleriPage extends StatelessWidget {
  const GaleriPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Galeri",
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}