import 'package:flutter/material.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/login/login_screen.dart';
import 'screens/home/home_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    "/": (context) => SplashScreen(),
    "/login": (context) => LoginScreen(),
    "/home": (context) => HomeScreen(),
  };
}
