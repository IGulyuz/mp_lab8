import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Task3Page extends StatefulWidget {
  const Task3Page({super.key});

  @override
  State<Task3Page> createState() => _Task3PageState();
}

class _Task3PageState extends State<Task3Page> {
  bool isDark = false;

  @override
  void initState() {
    super.initState();
    loadTheme();
  }

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isDark = prefs.getBool('theme_dark') ?? false;
    });
  }

  Future<void> saveTheme(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('theme_dark', value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isDark ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(title: const Text("Task 3: Theme Switch")),
        body: Center(
          child: SwitchListTile(
            title: const Text("Dark mode"),
            value: isDark,
            onChanged: (value) {
              setState(() {
                isDark = value;
              });
              saveTheme(value);
            },
          ),
        ),
      ),
    );
  }
}
