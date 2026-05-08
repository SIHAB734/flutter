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
  final List<String> _dataList = ['Item 1', 'Item 2'];
  final TextEditingController _controller = TextEditingController();

  void _tambahItem() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        _dataList.add(_controller.text.trim());
        _controller.clear();
      });
    }
  }

  void _hapusItem(int index) {
    setState(() {
      _dataList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data List'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildInputSection(),
          _buildListSection(),
        ],
      ),
    );
  }

  // ======================
  // INPUT SECTION
  // ======================
  Widget _buildInputSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Tambah item',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: _tambahItem,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 18,
              ),
            ),
            child: const Text('Tambah'),
          ),
        ],
      ),
    );
  }

  // ======================
  // LIST SECTION
  // ======================
  Widget _buildListSection() {
    return Expanded(
      child: ListView.builder(
        itemCount: _dataList.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            child: ListTile(
              title: Text(_dataList[index]),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => _hapusItem(index),
              ),
            ),
          );
        },
      ),
    );
  }
}