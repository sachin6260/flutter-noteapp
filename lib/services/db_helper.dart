import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/note.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), "notes.db");
    return await openDatabase(
      path,
      version: 2, //  bump version bcoz i added a new column
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE notes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            description TEXT,
            date TEXT,
            isPinned INTEGER DEFAULT 0
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          //  Add isPinned column with default value 0 (false)
          await db.execute(
            "ALTER TABLE notes ADD COLUMN isPinned INTEGER DEFAULT 0",
          );
        }
      },
    );
  }

  Future<int> insert(Note note) async {
    final dbClient = await db;
    return await dbClient.insert("notes", note.toMap());
  }

  Future<List<Note>> getNotes() async {
    final dbClient = await db;
    final res = await dbClient.query(
      "notes",
      orderBy: "isPinned DESC, date DESC",
    );
    return res.map((e) => Note.fromMap(e)).toList();
  }

  Future<int> update(Note note) async {
    final dbClient = await db;
    return await dbClient.update(
      "notes",
      note.toMap(),
      where: "id = ?",
      whereArgs: [note.id],
    );
  }

  Future<int> delete(int id) async {
    final dbClient = await db;
    return await dbClient.delete("notes", where: "id = ?", whereArgs: [id]);
  }
}
