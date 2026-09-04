import 'package:flutter/material.dart';

import '../resource/color_app_ecommerce.dart';

class ElevatedButtonApp extends StatelessWidget {
  VoidCallback function ;
  String buttonName ;
  Color color;
  Color colorText;

  ElevatedButtonApp({required this.function, required this.buttonName,
    required this.color, required this.colorText});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed:function,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          disabledBackgroundColor:color ,
          padding: EdgeInsets.all(6)
        ),
        child:Text(buttonName,
          style:Theme.of(context).textTheme.titleLarge?.copyWith(
            color: colorText
          )
        ),

    );
  }
}
