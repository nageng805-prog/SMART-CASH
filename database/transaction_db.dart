import 'db_helper.dart';
import '../models/sale.dart';

class TransactionDB {
  static Future insert(Sale s) async {
    final db = await DBHelper.db;
    await db.insert('sales', s.toMap());
  }

  static Future<List<Sale>> getAll() async {
    final db = await DBHelper.db;
    final res = await db.query('sales', orderBy: 'date DESC');
    return res.map((e) => Sale(
      id: e['id'] as int,
      product: e['product'] as String,
      qty: e['qty'] as int,
      total: e['total'] as int,
      date: e['date'] as String,
    )).toList();
  }
}
