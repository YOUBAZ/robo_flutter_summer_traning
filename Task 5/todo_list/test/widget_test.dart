import 'package:flutter_test/flutter_test.dart';
import 'package:todo_list/models/task.dart';

void main() {
  test('Task stores a title and content', () {
    const task = Task(
      title: 'Study Flutter',
      content: 'Learn Hive and SharedPreferences',
    );

    expect(task.title, 'Study Flutter');
    expect(task.content, 'Learn Hive and SharedPreferences');
  });
}
