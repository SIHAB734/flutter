import 'package:flutter/material.dart';

// ================= MODEL =================
class EmployeeModel {
  final String name;
  final String age;
  final String salary;

  const EmployeeModel({
    required this.name,
    required this.age,
    required this.salary,
  });
}

// ================= DATA =================
const List<EmployeeModel> employeeData = [
  EmployeeModel(name: "Deny Hidayatullah", age: "54", salary: "320800"),
  EmployeeModel(name: "Arie Gunawan", age: "45", salary: "400000"),
  EmployeeModel(name: "Sari Ningsih", age: "60", salary: "500000"),
  EmployeeModel(name: "Dhika A. Lanana", age: "37", salary: "280000"),
];

// ================= UI =================
class Employee extends StatelessWidget {
  const Employee({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Karyawan CRUD"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: employeeData.length,
        itemBuilder: (context, index) {
          final item = employeeData[index];

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Stack(
              children: [
                // CARD
                Card(
                  elevation: 2,
                  child: ListTile(
                    leading: const Icon(Icons.person, color: Colors.grey),
                    title: Text(
                      item.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text("Umur: ${item.age}"),
                    trailing: Text(
                      "Rp ${item.salary}",
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ),
                ),

                // 🔴 BADGE NEW
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    color: Colors.red,
                    child: const Text(
                      "NEW",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}