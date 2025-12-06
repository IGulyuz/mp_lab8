import 'package:flutter/material.dart';
import 'task1.dart';
import 'task2.dart';
import 'task3.dart';
import 'task4.dart';
import 'task5.dart';
import 'task6.dart';
import 'task7.dart';
import 'task8.dart';
import 'task9.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final tasks = [
    "Task 1 - Save Username",
    "Task 2 - Counter",
    "Task 3 - Switch Theme",
    "Task 4 - SQLite Setup",
    "Task 5 - Insert Notes",
    "Task 6 - Update/Delete Notes",
    "Task 7",
    "Task 8",
    "Task 9 - File Storage",
  ];

  final pages = const [
    Task1Page(),
    Task2Page(),
    Task3Page(),
    Task4Page(),
    Task5Page(),
    Task6Page(),
    Task7Page(),
    Task8Page(),
    Task9Page(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("mp_lab8 Tasks")),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(tasks[index]),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => pages[index]),
              );
            },
          );
        },
      ),
    );
  }
}
