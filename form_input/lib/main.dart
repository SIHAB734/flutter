import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: BelajarForm(),
    );
  }
}

class BelajarForm extends StatefulWidget {
  const BelajarForm({super.key}); // ✅ sudah const

  @override
  State<BelajarForm> createState() => _BelajarFormState();
}

class _BelajarFormState extends State<BelajarForm> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Arie Gunawan - Form Input"),
        backgroundColor: Colors.blue,
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "NIM",
                  icon: Icon(Icons.key),
                ),
              ),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Nama Lengkap",
                  icon: Icon(Icons.person),
                ),
              ),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Tempat Lahir",
                  icon: Icon(Icons.home),
                ),
              ),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Tanggal Lahir",
                  icon: Icon(Icons.calendar_month),
                ),
              ),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Alamat",
                  icon: Icon(Icons.location_on),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    debugPrint("Valid");
                  }
                },
                child: const Text("Submit"),
              )
            ],
          ),
        ),
      ),
    );
  }
}