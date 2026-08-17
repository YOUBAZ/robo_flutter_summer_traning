import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/task.dart';
import 'screens/home_screen.dart';

const String tasksBoxName = 'tasks';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter(TaskAdapter());
  }

  final Box<Task> tasksBox = await Hive.openBox<Task>(tasksBoxName);
  final SharedPreferences preferences = await SharedPreferences.getInstance();

  runApp(TodoApp(tasksBox: tasksBox, preferences: preferences));
}

class TodoApp extends StatelessWidget {
  const TodoApp({required this.tasksBox, required this.preferences, super.key});

  final Box<Task> tasksBox;
  final SharedPreferences preferences;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do List',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: HomeScreen(taskBox: tasksBox, preferences: preferences),
    );
  }
}
