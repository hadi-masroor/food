import 'package:flutter/material.dart';
import 'package:food/constants/widgets/widgets_button_navigation.dart';
import 'package:food/screens/home/home_screen.dart';

class LoginScreen extends StatefulWidget {
  static const String routeName = '/loginScreen'; 

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            WidgetButtonNavigation(
              name: 'ورود به صورت مهمان', 
              color:Colors.green,
              enable: true,
              function: () {
                ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                content: Center(child: Text("به برنامه خوش آمدید")),
                ),
                );
                Navigator.pushNamed(context, HomeScreen.routeName);
              },
            ),
            WidgetButtonNavigation(name: 'ورود با نام کاربری', color: Colors.blue, function: (){}),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(onPressed: (){}, child: const Text('ثبت نام')),
                const Text('آیا حساب کاربری ندارید؟'),
                
              ],
            ),
            TextButton(onPressed: (){}, child: const Text('سیاست حفظ حریم خصوصی')),
          ],
        ),
        ),
    );
}
}