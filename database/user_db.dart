import 'db_helper.dart';

class UserDB {
  static Future<bool> login(String username, String password) async {
    final db = await DBHelper.db;
    final res = await db.query(
      "users",
      where: "username=? AND password=?",
      whereArgs: [username, password],
    );
    return res.isNotEmpty;
  }

  static Future<void> register(String username, String password) async {
    final db = await DBHelper.db;
    await db.insert("users", {
      "username": username,
      "password": password,
    });
  }
}
