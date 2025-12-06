import 'package:flutter/material.dart';
import 'db/db_helper.dart';
import 'db/note_model.dart';

class Task5Page extends StatefulWidget {
  const Task5Page({super.key});

  @override
  State<Task5Page> createState() => _Task5PageState();
}

class _Task5PageState extends State<Task5Page> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  Future<void> addNote() async {
    final note = Note(
      title: titleController.text,
      content: contentController.text,
    );
    await DBHelper.instance.insertNote(note);

    titleController.clear();
    contentController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Note added!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 5: Insert Note")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: "Title")),
            TextField(controller: contentController, decoration: const InputDecoration(labelText: "Content")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: addNote, child: const Text("Save"))
          ],
        ),
      ),
    );
  }
}
