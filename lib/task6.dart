import 'package:flutter/material.dart';
import 'db/db_helper.dart';
import 'db/note_model.dart';

class Task6Page extends StatefulWidget {
  const Task6Page({super.key});

  @override
  State<Task6Page> createState() => _Task6PageState();
}

class _Task6PageState extends State<Task6Page> {
  List<Note> notes = [];

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future<void> loadNotes() async {
    notes = await DBHelper.instance.getNotes();
    setState(() {});
  }

  void deleteNote(int id) async {
    await DBHelper.instance.deleteNote(id);
    loadNotes();
  }

  void editNote(Note note) async {
    final titleCtrl = TextEditingController(text: note.title);
    final contentCtrl = TextEditingController(text: note.content);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Note"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleCtrl),
            TextField(controller: contentCtrl),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final updated = Note(
                id: note.id,
                title: titleCtrl.text,
                content: contentCtrl.text,
              );

              await DBHelper.instance.updateNote(updated);

              Navigator.pop(context);
              loadNotes();
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 6: Update/Delete Notes")),
      body: ListView(
        children: notes.map((note) {
          return ListTile(
            title: Text(note.title),
            subtitle: Text(note.content),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => editNote(note)),
                IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => deleteNote(note.id!))
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
