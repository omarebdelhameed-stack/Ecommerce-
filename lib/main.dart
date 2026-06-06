import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

import 'e_commerce/core/resource/app_theme.dart';
import 'e_commerce/feature/auth/sign in/sign_in.dart';
import 'e_commerce/feature/auth/sign up/sign_up.dart';
import 'e_commerce/feature/splash/splash_screen.dart';
import 'my_bolc_observer.dart';


void main()async  {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  final  directory = await getApplicationDocumentsDirectory();
  Hive.init(directory.path);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.routeName,
      routes:{
        SplashScreen.routeName : (context)=> SplashScreen(),
        SignIn.routeName : (context) => SignIn(),
        SignUp.routeName : (context) => SignUp(),
    },
      theme:AppThemeEcommerce.lightThemeEcommerce,
    );
  }
}