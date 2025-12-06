import 'package:flutter/material.dart';

class Task4Page extends StatelessWidget {
  const Task4Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 4: SQLite Setup")),
      body: const Center(
        child: Text("Database created successfully."),
      ),
    );
  }
}
