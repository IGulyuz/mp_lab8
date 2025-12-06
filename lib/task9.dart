import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class Task9Page extends StatefulWidget {
  const Task9Page({super.key});

  @override
  State<Task9Page> createState() => _Task9PageState();
}

class _Task9PageState extends State<Task9Page> {
  final controller = TextEditingController();
  String savedText = "";

  Future<String> getFilePath() async {
    final dir = await getApplicationDocumentsDirectory();
    return "${dir.path}/data.txt";
  }

  Future<void> saveFile() async {
    final file = File(await getFilePath());
    await file.writeAsString(controller.text);
  }

  Future<void> readFile() async {
    final file = File(await getFilePath());
    if (await file.exists()) {
      savedText = await file.readAsString();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 9: File Storage")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: controller),
            const SizedBox(height: 15),
            ElevatedButton(onPressed: saveFile, child: const Text("Save")),
            ElevatedButton(onPressed: readFile, child: const Text("Read")),
            const SizedBox(height: 20),
            Text("Saved: $savedText"),
          ],
        ),
      ),
    );
  }
}
