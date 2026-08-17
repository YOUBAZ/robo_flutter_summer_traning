import 'package:hive/hive.dart';

class Task {
  const Task({required this.title, required this.content});
  final String title;
  final String content;
}

class TaskAdapter extends TypeAdapter<Task> {
  @override
  final typeId = 0;

  @override
  Task read(BinaryReader reader) {
    final numberOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numberOfFields; i++) reader.readByte(): reader.read(),
    };
    return Task(
      title: fields[0] as String? ?? '',
      content: fields[1] as String? ?? '',
    );
  }

  @override
  void write(BinaryWriter writer, Task task) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(task.title)
      ..writeByte(1)
      ..write(task.content);
  }
}
