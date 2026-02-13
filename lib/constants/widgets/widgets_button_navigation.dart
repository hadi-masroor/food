// Button have not Animation
// Button is State less Widget

import 'package:flutter/material.dart';

// ignore: must_be_immutable
class WidgetButtonNavigation extends StatelessWidget {
  String? name;
  Color? color;
  bool enable = true;
  //Function? function ;
  VoidCallback function;
  


  WidgetButtonNavigation(
    {
      super.key,
      required this.name,
      required this.color,
      enable,
      required this.function,
    }
    ){
      if(enable == null){
        enable =true;
      }
      else{
        this.enable = enable;
      }
    }

  @override
  Widget build(BuildContext context) {
    return InkWell(
              onTap: (){
                if(enable){
                  // Enable Button
                  function();
                }
                else{
                  // Disable Button

                }
              },
              child: Container(
                width: 180,
                height: 50,
                margin: EdgeInsets.all(8),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: enable? color!:Colors.grey,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.grey,blurRadius: 8,)],
                ),
                child: Text(name!,style: TextStyle(fontWeight: FontWeight.bold),),

              ),
            );
  }
}