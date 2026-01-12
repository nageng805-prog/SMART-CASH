import 'package:flutter/material.dart';
import 'theme.dart';
import 'routes.dart';

void main() {
  runApp(const SmartCashApp());
}

class SmartCashApp extends StatelessWidget {
  const SmartCashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "SmartCash",
      theme: AppTheme.lightTheme,
      routes: AppRoutes.routes,
      initialRoute: "/",
      debugShowCheckedModeBanner: false,
    );
  }
}
