import 'package:flutter/material.dart';
import '../../database/transaction_db.dart';
import '../../models/sale.dart';

class HistoryScreen extends StatefulWidget {
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Sale> data = [];

  void load() async {
    data = await TransactionDB.getAll();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Riwayat Transaksi")),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (c, i) {
          final s = data[i];
          return Card(
            child: ListTile(
              title: Text(s.product),
              subtitle: Text("${s.qty} pcs • ${s.date}"),
              trailing: Text("Rp ${s.total}"),
            ),
          );
        },
      ),
    );
  }
}
