import 'package:flutter/material.dart';
import 'package:provider/provider.dart';import '../  providers/employee_provider.dart';

import '../providers/employee_provider.dart';
import 'add_edit_employee_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EmployeeProvider>(context);

    return Scaffold(
      // تغيير لون خلفية الصفحة
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        title: const Text("Employees"),
        // تغيير لون الـ AppBar
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white, // لون النص/icons
        elevation: 4,
      ),
      body: provider.employees.isEmpty
          ? const Center(
        child: Text(
          "No employees yet!",
          style: TextStyle(fontSize: 18, color: Colors.black54),
        ),
      )
          : ListView.builder(
        itemCount: provider.employees.length,
        itemBuilder: (context, index) {
          final employee = provider.employees[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            color: Colors.white,
            elevation: 2,
            child: ListTile(
              title: Text(employee.name),
              subtitle: Text(employee.position),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.orange),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddEditEmployeeScreen(
                              isEdit: true,
                              index: index,
                              employee: employee),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      provider.deleteEmployee(index);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => const AddEditEmployeeScreen()),
          );
        },
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
      ),
    );
  }
}
