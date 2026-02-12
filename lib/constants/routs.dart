import 'package:flutter/material.dart';
import 'package:food/screens/home/home_screen.dart';
import 'package:food/screens/login/login_screen.dart';
import 'package:food/screens/splash/splash_screen.dart';

class Routes {
  static Map<String,Widget Function(BuildContext)> routeNames = {
    
    
    HomeScreen.routeName : (_) => HomeScreen(),
    SplashScreen.routeName : (_) => SplashScreen(),
    LoginScreen.routeName : (_) => LoginScreen(),
  };
}