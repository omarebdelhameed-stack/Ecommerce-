import 'package:flutter/material.dart';

import 'color_app_ecommerce.dart';
class AppThemeEcommerce {
  static final ThemeData lightThemeEcommerce = ThemeData(
    primaryColor: ColorAppEcommerce.darkBlueColor,
      scaffoldBackgroundColor:ColorAppEcommerce.whiteColor,
    appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(
        color: ColorAppEcommerce.darkBlueColor
      ),
      elevation: 0,
      backgroundColor: ColorAppEcommerce.whiteColor,
      centerTitle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        )
      )
    ),
      canvasColor: ColorAppEcommerce.whiteColor,
      drawerTheme:const DrawerThemeData(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        shadowColor: Colors.transparent,
        scrimColor: Colors.transparent,
        elevation: 0
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(
          color:ColorAppEcommerce.whiteColor ,
          fontWeight:FontWeight.bold ,
          fontSize:30 ,
        ),
        bodyMedium: TextStyle(
          color:ColorAppEcommerce.whiteColor ,
          fontWeight:FontWeight.w700 ,
          fontSize: 25,
        ),
        bodySmall: TextStyle(
          color: ColorAppEcommerce.whiteColor,
          fontSize:25 ,
          fontWeight:FontWeight.bold,
        ),
        titleLarge: TextStyle(
          color: ColorAppEcommerce.darkBlueColor,
          fontSize:20 ,
          fontWeight:FontWeight.w400 ,
        ),
      )

  );
}