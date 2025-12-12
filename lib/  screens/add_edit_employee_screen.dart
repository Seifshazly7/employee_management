import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../  providers/employee_provider.dart';
import '../providers/employee_provider.dart';
import '../models/employee_model.dart';

class AddEditEmployeeScreen extends StatefulWidget {
  final bool isEdit;
  final int? index;
  final EmployeeModel? employee;

  const AddEditEmployeeScreen(
      {this.isEdit = false, this.index, this.employee, super.key});

  @override
  State<AddEditEmployeeScreen> createState() => _AddEditEmployeeScreenState();
}

class _AddEditEmployeeScreenState extends State<AddEditEmployeeScreen> {
  final nameCtrl = TextEditingController();
  final positionCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.isEdit && widget.employee != null) {
      nameCtrl.text = widget.employee!.name;
      positionCtrl.text = widget.employee!.position;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EmployeeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEdit ? "Edit Employee" : "Add Employee"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: positionCtrl,
              decoration: const InputDecoration(labelText: "Position"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final name = nameCtrl.text;
                final position = positionCtrl.text;

                if (widget.isEdit) {
                  provider.updateEmployee(
                      widget.index!, EmployeeModel(name: name, position: position));
                } else {
                  provider.addEmployee(EmployeeModel(name: name, position: position));
                }

                Navigator.pop(context);
              },
              child: Text(widget.isEdit ? "Update" : "Add"),
            )
          ],
        ),
      ),
    );
  }
}
