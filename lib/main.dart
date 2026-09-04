import 'package:bloc/bloc.dart';
import 'package:e_commerce/e_commerce/feature/cart/cubit/get_cart_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

import 'e_commerce/core/resource/app_theme.dart';
import 'e_commerce/core/widget/shared_preferences.dart';
import 'e_commerce/di/di.dart';
import 'e_commerce/feature/auth/sign in/sign_in.dart';
import 'e_commerce/feature/auth/sign up/sign_up.dart';
import 'e_commerce/feature/cart/cart_screen.dart';
import 'e_commerce/feature/cart/cubit/get_cart_view_model.dart';
import 'e_commerce/feature/homeScreen/category_tab/cubit/product_view_model.dart';
import 'e_commerce/feature/homeScreen/category_tab/product_details.dart';
import 'e_commerce/feature/homeScreen/fav_tab/cubit/fav_view_model.dart';
import 'e_commerce/feature/homeScreen/home_screen.dart';
import 'e_commerce/feature/homeScreen/profile_tab/cubit/user_update_view_model.dart';
import 'my_bolc_observer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesUtils.init();
  Bloc.observer = MyBlocObserver();
  final directory = await getApplicationDocumentsDirectory();
  Hive.init(directory.path);
  String route ;
  var token = SharedPreferencesUtils.getData('token');
  if (token != null && token
      .toString()
      .isNotEmpty) {
   route = HomeScreen.routeName ;
  } else {
    route = SignIn.routeName ;
  }
  runApp(MyApp(route:route,));
}

class MyApp extends StatelessWidget {
   MyApp({super.key,required this.route});
  String route;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Product ViewModel
        BlocProvider<ProductViewModel>(
          create: (context) =>
              ProductViewModel(
                productViewModel(),
                addCartViewModel(),
                addWishList(),
              ),
        ),

        // User Profile & Update ViewModel
        BlocProvider<UserUpdateViewModel>(
          create: (context) =>
              UserUpdateViewModel(
                  getAllUsers(),
                  updateUser(),
                  updatePasswordUseCase()
              ),
        ),

        // Wishlist / Favorites ViewModel
        BlocProvider<GetWishViewModel>(
          create: (context) =>
              GetWishViewModel(
                getWish(),
                delFav(),
              ),
        ),
        BlocProvider<GetCartViewModel>(
          create: (context) => GetCartViewModel(
            getCart(),
            delCart(),
            updateCart()

              ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: route,
        routes: {
          SignIn.routeName: (context) => SignIn(),
          SignUp.routeName: (context) => SignUp(),
          HomeScreen.routeName: (context) => HomeScreen(),
          CartScreen.routeName: (context) => CartScreen(),
          ProductDetails.routeName: (context) => ProductDetails(),
        },
        theme: AppThemeEcommerce.lightThemeEcommerce,
      ),
    );
  }
}