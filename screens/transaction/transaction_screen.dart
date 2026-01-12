import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../database/product_db.dart';
import '../../database/transaction_db.dart';
import '../../models/product.dart';
import '../../models/sale.dart';
import 'history_screen.dart';

class TransactionScreen extends StatefulWidget {
  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  List<Product> products = [];
  Product? selected;
  final qty = TextEditingController();

  void load() async {
    products = await ProductDB.getAll();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  void save() async {
    if (selected == null || qty.text.isEmpty) return;

    final q = int.parse(qty.text);
    final total = q * selected!.price;
    final date = DateFormat('yyyy-MM-dd').format(DateTime.now());

    await TransactionDB.insert(
      Sale(product: selected!.name, qty: q, total: total, date: date),
    );

    qty.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Transaksi berhasil disimpan")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Transaksi"),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => HistoryScreen()));
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            DropdownButton<Product>(
              hint: const Text("Pilih Produk"),
              value: selected,
              isExpanded: true,
              items: products.map((p) {
                return DropdownMenuItem(value: p, child: Text(p.name));
              }).toList(),
              onChanged: (v) {
                setState(() {
                  selected = v;
                });
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: qty,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Jumlah"),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: save,
              child: const Text("Simpan Transaksi"),
            )
          ],
        ),
      ),
    );
  }
}
