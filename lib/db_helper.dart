import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _database;

  // Singleton pattern
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  // Initialize DB
  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'user.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            lastname TEXT,
            address TEXT
          )
        ''');
      },
    );
  }

  // Insert data
  Future<int> insertUser(String name, String lastname, String address) async {
    final db = await database;

    return await db.insert('users', {
      'name': name,
      'lastname': lastname,
      'address': address,
    });
  }

  // Fetch data
  Future<List<Map<String, dynamic>>> getUsers() async {
    final db = await database;
    return db.query('users');
  }
}