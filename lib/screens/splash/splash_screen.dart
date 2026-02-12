import 'package:flutter/material.dart';
import 'package:food/screens/home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/splashScreen'; 

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
   
    // TODO: implement initState
    super.initState();
    
  }
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: Column(
        children: [
          Center(child: Text('Splash'),),
          IconButton(onPressed: (){
            Navigator.pushNamed(context, HomeScreen.routeName);
          }, icon: Icon(Icons.ads_click)),
        ],
      ),
      

      

    );
  }
}