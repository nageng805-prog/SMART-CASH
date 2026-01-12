import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../product/product_list.dart';
import '../transaction/transaction_screen.dart';
import '../report/monthly_report.dart';
import '../report/chart_screen.dart';

class HomeScreen extends StatelessWidget {

  Future logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("login", false);
    Navigator.pushReplacementNamed(context, "/login");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SmartCash"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => logout(context),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          childAspectRatio: 1.1,
          children: [
            menu(context, Icons.inventory, "Produk", ProductList()),
            menu(context, Icons.point_of_sale, "Transaksi", TransactionScreen()),
            menu(context, Icons.receipt_long, "Laporan", MonthlyReport()),
            menu(context, Icons.bar_chart, "Grafik", ChartScreen()),
          ],
        ),
      ),
    );
  }

  Widget menu(BuildContext context, IconData icon, String text, Widget page) {
    return Card(
      child: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Colors.blue),
            const SizedBox(height: 10),
            Text(text, style: const TextStyle(fontSize: 16))
          ],
        ),
      ),
    );
  }
}
