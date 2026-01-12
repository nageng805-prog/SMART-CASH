import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'smartcash.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute("""
        CREATE TABLE users(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          username TEXT NOT NULL,
          password TEXT NOT NULL
        )
        """);

        await db.execute("""
        CREATE TABLE products(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          price INTEGER,
          stock INTEGER
        )
        """);

        await db.execute("""
        CREATE TABLE sales(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          product TEXT,
          qty INTEGER,
          total INTEGER,
          date TEXT
        )
        """);

        // 🔥 AUTO CREATE DEFAULT USER
        await db.insert("users", {
          "username": "admin",
          "password": "1234"
        });
      },
    );
  }
}
