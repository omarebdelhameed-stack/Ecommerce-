import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/resource/images.dart';
import '../auth/sign in/sign_in.dart';

class SplashScreen extends StatefulWidget {

 static String routeName = 'splash_screen' ;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    Timer(Duration(seconds: 3),(){
      Navigator.pushNamed(context,SignIn.routeName);
    });
    return Scaffold(
      body: Image.asset(
        AppImages.splashScreen,
        fit: BoxFit.cover,
        height: double.infinity,
        width: double.infinity,
      ),
    );
  }
}
