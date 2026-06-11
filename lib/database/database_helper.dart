import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static Database? _db;

  static Future<Database> getDatabase() async {
    if (_db != null) return _db!;

    _db = await openDatabase(
      join(await getDatabasesPath(), 'laporan.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE reports(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          description TEXT,
          imagePath TEXT,
          latitude TEXT,
          longitude TEXT
        )
        ''');
      },
    );

    return _db!;
  }

  static Future<int> insertReport(
      Map<String, dynamic> data) async {
    final db = await getDatabase();
    return db.insert('reports', data);
  }

  static Future<List<Map<String, dynamic>>>
      getReports() async {
    final db = await getDatabase();
    return db.query('reports', orderBy: 'id DESC');
  }
}