import 'package:flutter/material.dart';
import 'package:food/constants/routs.dart';
import 'package:food/screens/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Food',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      routes: Routes.routeNames,
      initialRoute: SplashScreen.routeName,

      //home: Not Home
    );
  }
}
