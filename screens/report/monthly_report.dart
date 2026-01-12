import 'package:flutter/material.dart';
import '../../database/transaction_db.dart';
import '../../utils/share_helper.dart';

class MonthlyReport extends StatefulWidget {
  @override
  State<MonthlyReport> createState() => _MonthlyReportState();
}

class _MonthlyReportState extends State<MonthlyReport> {
  int total = 0;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    final data = await TransactionDB.getAll();
    int sum = 0;
    for (var s in data) {
      sum += s.total;
    }
    setState(() {
      total = sum;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Laporan Bulanan")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Total Penjualan", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text("Rp $total",
                style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                ShareHelper.sendWhatsapp("Total penjualan SmartCash: Rp $total");
              },
              child: const Text("Kirim ke WhatsApp"),
            ),
            ElevatedButton(
              onPressed: () {
                ShareHelper.sendEmail("Total penjualan SmartCash: Rp $total");
              },
              child: const Text("Kirim ke Email"),
            ),
          ],
        ),
      ),
    );
  }
}
