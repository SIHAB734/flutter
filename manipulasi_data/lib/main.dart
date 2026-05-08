import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MyAppState(),
    );
  }
}

class MyAppState extends StatefulWidget {
  const MyAppState({super.key});

  @override
  State<MyAppState> createState() => _MyAppStateState();
}

class _MyAppStateState extends State<MyAppState> {
  List<String> dataList = ['Item 1', 'Item 2', 'Item 3'];

  // Tambah item
  void addItem() {
    setState(() {
      dataList.add('New Item');
    });
  }

  // Update item
  void updateItem(int index) {
    setState(() {
      dataList[index] = 'Updated Item';
    });
  }

  // Hapus item
  void deleteItem(int index) {
    setState(() {
      dataList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contoh Data Manipulasi'),
      ),
      body: ListView.builder(
        itemCount: dataList.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(dataList[index]),
            onTap: () {
              updateItem(index); // klik = update
            },
            onLongPress: () {
              deleteItem(index); // tahan = hapus
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addItem,
        child: const Icon(Icons.add),
      ),
    );
  }
}