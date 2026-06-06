import 'package:flutter/material.dart';

import '../resource/color_app_ecommerce.dart';

class ElevatedButtonApp extends StatelessWidget {
  Function function ;
  String buttonName ;
  ElevatedButtonApp({required this.function, required this.buttonName});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed:function(),
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorAppEcommerce.whiteColor,
          disabledBackgroundColor:ColorAppEcommerce.whiteColor ,
          padding: EdgeInsets.all(8),
        ),
        child:Text(buttonName,
          style:Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: ColorAppEcommerce.darkBlueColor
          )
        ),

    );
  }
}
