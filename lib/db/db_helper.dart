import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'note_model.dart';

class DBHelper {
  static final DBHelper instance = DBHelper._init();
  static Database? _database;

  DBHelper._init();

  Future<Database> get db async {
    if (_database != null) return _database!;
    _database = await _initDB("notes.db");
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        content TEXT
      )
    ''');
  }

  Future<int> insertNote(Note note) async {
    final database = await db;
    return await database.insert("notes", note.toMap());
  }

  Future<List<Note>> getNotes() async {
    final database = await db;
    final result = await database.query("notes");
    return result.map((e) => Note.fromMap(e)).toList();
  }

  Future<int> updateNote(Note note) async {
    final database = await db;
    return await database.update("notes", note.toMap(),
        where: "id = ?", whereArgs: [note.id]);
  }

  Future<int> deleteNote(int id) async {
    final database = await db;
    return await database.delete("notes", where: "id = ?", whereArgs: [id]);
  }
}
