import 'package:hive/hive.dart';

part 'employee_model.g.dart';

@HiveType(typeId: 0)
class EmployeeModel {
  @HiveField(0)
  String name;

  @HiveField(1)
  String position;

  EmployeeModel({required this.name, required this.position});
}
