import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/employee_model.dart';

class EmployeeProvider extends ChangeNotifier {
  List<EmployeeModel> _employees = [];

  List<EmployeeModel> get employees => _employees;

  late Box<EmployeeModel> _employeeBox;

  Future<void> loadEmployees() async {
    _employeeBox = Hive.box<EmployeeModel>('employeeBox');
    _employees = _employeeBox.values.toList();
    notifyListeners();
  }

  void addEmployee(EmployeeModel employee) {
    _employeeBox.add(employee);
    _employees = _employeeBox.values.toList();
    notifyListeners();
  }

  void updateEmployee(int index, EmployeeModel employee) {
    _employeeBox.putAt(index, employee);
    _employees = _employeeBox.values.toList();
    notifyListeners();
  }

  void deleteEmployee(int index) {
    _employeeBox.deleteAt(index);
    _employees = _employeeBox.values.toList();
    notifyListeners();
  }
}
