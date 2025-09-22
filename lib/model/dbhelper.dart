import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../model/note.dart';
// import '../screens//profile.dart'; // FIXED import

class DBHelper {
  static Database? _db;

  Future<Database> get database async => _db ??= await initDB();

  Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'notes_app.db');
    return openDatabase(path, version: 1, onCreate: (db, v) async {
      await db.execute('''
        CREATE TABLE notes (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          description TEXT,
          date TEXT,
          images TEXT
          isLoggedIn INTEGER
        )
      ''');
      await db.execute('''
        CREATE TABLE profile (
          id INTEGER PRIMARY KEY,
          name TEXT,
          email TEXT,
          imagePath TEXT
          isLoggedIn INTEGER
        )
      ''');
    });
  }

  // Notes CRUD
  Future<int> insertNote(Note n) async => (await database).insert('notes', n.toMap());

  Future<List<Note>> getNotes() async {
    final db = await database;
    final rows = await db.query('notes');
    return rows.map((r) => Note.fromMap(r)).toList();
  }

  Future<int> updateNote(Note n) async =>
      (await database).update('notes', n.toMap(), where: 'id=?', whereArgs: [n.id]);

  Future<int> deleteNote(int id) async =>
      (await database).delete('notes', where: 'id=?', whereArgs: [id]);

  // Profile CRUD
  Future<void> saveProfile(Profile p) async {
    final db = await database;
    await db.insert('profile', p.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<Profile?> getProfile() async {
    final db = await database;
    final rows = await db.query('profile');
    return rows.isNotEmpty ? Profile.fromMap(rows.first) : null;
  }
}
// Future<void> logoutUser() async {
//   final db = await DBHelper().database;
//   await db.update('users', {'isLoggedIn': 0},
//       where: 'isLoggedIn = ?', whereArgs: [1]);
// }
Future<void> clearNotes() async {
  final db = await DBHelper().database;
  await db.delete('notes'); // caution: deletes all notes!
}
