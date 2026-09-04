import 'package:e_commerce/e_commerce/feature/homeScreen/category_tab/category_tab.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/cubit/home_state.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/fav_tab/fav_Tab.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/home%20_tab/home_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../profile_tab/profile_tab.dart';

class HomeViewModel extends Cubit<homeState>{

  HomeViewModel():super(homeInitialState());

  int selected = 0 ;
  List<Widget> tabs = [
    HomeTab(),
    CategoryTab(),
    FavTab(),
    ProfileTab(),
  ];

  void changeSelectedIndex(int selectIndex){
    emit(homeInitialState());
    selected = selectIndex;
    emit(ChangeSelectedIndexState());
  }
}