import 'package:hive/hive.dart';

@HiveType(typeId: 0)
class EmployeeModel {
  @HiveField(0)
  String name;

  @HiveField(1)
  String position;

  EmployeeModel({required this.name, required this.position});
}

class EmployeeModelAdapter extends TypeAdapter<EmployeeModel> {
  @override
  final int typeId = 0;

  @override
  EmployeeModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++)
        reader.readByte(): reader.read(),
    };

    return EmployeeModel(
      name: fields[0] as String,
      position: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, EmployeeModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.position);
  }
}