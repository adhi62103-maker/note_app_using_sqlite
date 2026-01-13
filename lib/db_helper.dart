import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static final DBHelper instence = DBHelper._init();
  Database? database;
  DBHelper._init();
  Future<Database> get databases async {
    if (database != null) {
      return database!;
    }
    database = await _initDB("notesDB");
    return database!;
  }

  Future<Database> _initDB(String filename) async {
    final dbpath = await getDatabasesPath();
    final path = join(dbpath, filename);
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          '''CREATE TABLE notes ( id INTEGER PRIMARYKEY, title TEXT,descrption TEXT)''',
        );
      },
    );
  }

  Future<void> insertnote(String title, String description) async {
    final db = await databases;
    await db.insert("notes", {title: title, description: description});
  }

  Future<List<Map<String, dynamic>>> getnotes() async {
    final db = await databases;
    return await db.query("notes");
  }
}
