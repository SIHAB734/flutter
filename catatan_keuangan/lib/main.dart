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

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // 🔴 HEADER + SUMMARY (pakai Stack)
          Stack(
            children: [
              backgroundHeader(),
              summaryCash(),
            ],
          ),

          // 🔽 LIST TRANSAKSI
          Expanded(
            child: ListView(
              children: [
                cardDetail("Makan Siang", "Beli makan di warung", "15000", "out"),
                cardDetail("Bonus", "Dapat bonus", "30000000", "in"),
                cardDetail("Beli Baju", "Baju kemeja", "250000", "out"),
              ],
            ),
          )
        ],
      ),
    );
  }

  // 🔴 HEADER MERAH
  Widget backgroundHeader() {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      padding: const EdgeInsets.only(top: 60, left: 20),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Arie Gunawan",
            style: TextStyle(
              fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "0817708510",
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }

  // ⚪ CARD SUMMARY
  Widget summaryCash() {
    return Positioned(
      top: 140,
      left: 20,
      right: 20,
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(blurRadius: 5, color: Colors.grey),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Penghasilan"),
                Text(
                  "Rp30.000.000",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Pengeluaran"),
                Text(
                  "Rp265.000",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 📋 CARD TRANSAKSI
  Widget cardDetail(String title, String desc, String price, String type) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 5,
      child: ListTile(
        leading: Icon(
          type == "out"
              ? Icons.arrow_upward
              : Icons.arrow_downward,
          color: type == "out" ? Colors.red : Colors.green,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(desc),
        trailing: Text(
          "Rp $price",
          style: TextStyle(
            color: type == "out" ? Colors.red : Colors.green,
          ),
        ),
      ),
    );
  }
}