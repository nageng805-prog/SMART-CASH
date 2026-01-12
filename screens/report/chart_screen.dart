import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../database/transaction_db.dart';

class ChartScreen extends StatefulWidget {
  @override
  State<ChartScreen> createState() => _ChartScreenState();
}

class _ChartScreenState extends State<ChartScreen> {
  List<double> monthly = List.filled(12, 0);

  void load() async {
    final data = await TransactionDB.getAll();
    for (var s in data) {
      final m = DateTime.parse(s.date).month - 1;
      monthly[m] += s.total.toDouble();
    }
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
      appBar: AppBar(title: const Text("Grafik Penjualan")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BarChart(
          BarChartData(
            barGroups: List.generate(12, (i) {
              return BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: monthly[i],
                    color: Colors.blue,
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
