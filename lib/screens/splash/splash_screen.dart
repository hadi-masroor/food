import 'package:flutter/material.dart';
import 'package:food/screens/login/login_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/splashScreen'; 

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool isLoading = true;
  @override
  void initState() {
   
    // TODO: implement initState
    super.initState();

    Future.delayed(Duration(seconds: 2),() {
      setState(() {
        isLoading =false;
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginScreen(),), (route) => false);
      });
    },);
    
  }
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if(isLoading) ...[
            Center(child: Text('{LOGO APP FOOD}')),
            SizedBox(height: 24,),
            CircularProgressIndicator(
              color: Colors.green,
              strokeWidth: 5,
              
            ),
           // LinearProgressIndicator(),
            
            


          ],
          
        ],
      ),
      

      

    );
  }
}