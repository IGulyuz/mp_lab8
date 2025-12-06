import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Task1Page extends StatefulWidget {
  const Task1Page({super.key});

  @override
  State<Task1Page> createState() => _Task1PageState();
}

class _Task1PageState extends State<Task1Page> {
  final TextEditingController _controller = TextEditingController();
  String savedUsername = "";

  @override
  void initState() {
    super.initState();
    loadUsername();
  }

  Future<void> loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      savedUsername = prefs.getString('username') ?? "";
    });
  }

  Future<void> saveUsername() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', _controller.text);
    loadUsername();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 1: Save Username")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Enter username",
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: saveUsername,
              child: const Text("Save"),
            ),
            const SizedBox(height: 30),
            Text("Saved username: $savedUsername"),
          ],
        ),
      ),
    );
  }
}
