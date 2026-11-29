import 'package:flutter/material.dart';
import '../resource/color_app_ecommerce.dart';

class TextButtonApp extends StatelessWidget {
  VoidCallback function ;
  String buttonName ;
  TextButtonApp({required this.function, required this.buttonName});

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed:function,
        child:Text(buttonName,
          style:Theme.of(context).textTheme.titleMedium?.copyWith(
              color: ColorAppEcommerce.whiteColor
          ),
        ),

    );
  }
}
