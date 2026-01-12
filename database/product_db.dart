import 'db_helper.dart';
import '../models/product.dart';

class ProductDB {
  static Future insert(Product p) async {
    final db = await DBHelper.db;
    await db.insert('products', p.toMap());
  }

  static Future<List<Product>> getAll() async {
    final db = await DBHelper.db;
    final res = await db.query('products');
    return res.map((e) => Product(
      id: e['id'] as int,
      name: e['name'] as String,
      price: e['price'] as int,
      stock: e['stock'] as int,
    )).toList();
  }

  static Future delete(int id) async {
    final db = await DBHelper.db;
    await db.delete('products', where: 'id=?', whereArgs: [id]);
  }
}
