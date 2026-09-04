import 'package:e_commerce/e_commerce/core/resource/color_app_ecommerce.dart';
import 'package:e_commerce/e_commerce/core/resource/images.dart';
import 'package:e_commerce/e_commerce/feature/cart/cart_screen.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/category_tab/cubit/product_state.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/category_tab/cubit/product_view_model.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/cubit/home_state.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/cubit/home_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/resource/app_constants.dart';

class HomeScreen extends StatefulWidget {
  static String routeName = "home screen";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeViewModel viewModel = HomeViewModel();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeViewModel, homeState>(
      bloc: viewModel,
      builder: (context, state) {
        final size = MediaQuery.of(context).size;
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            titleSpacing: size.width * 0.03,
            toolbarHeight: size.height * 0.15,
            title: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4.0),
                  child: Image.asset(
                    AppImages.routeAppBar,
                    alignment: Alignment.centerLeft,
                    fit: BoxFit.contain,
                    height: size.height * 0.032,
                  ),
                ),
                SizedBox(height: size.height * 0.01),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: size.height * 0.05, // ضبط ارتفاع شريط البحث
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: ColorAppEcommerce.whiteColor,
                          border: Border.all(
                            color: ColorAppEcommerce.darkBlueColor,
                            width: 2,
                          ),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: size.width * 0.03,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.search,
                              size: size.width * 0.055,
                              color: ColorAppEcommerce.darkBlueColor,
                            ),
                            SizedBox(width: size.width * 0.02),
                            Expanded(
                              child: Text(
                                AppConstants.searchText,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                  color: ColorAppEcommerce.darkBlueColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: size.width * 0.03),
                    BlocBuilder<ProductViewModel, ProductState>(
                      bloc: ProductViewModel.get(context),
                      builder: (context, productState) {
                        return Badge(
                          label: Text(
                            ProductViewModel.get(context)
                                .numCartItem
                                .toString(),
                          ),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                CartScreen.routeName,
                              );
                            },
                            icon: Image.asset(
                              IconImages.vectorIcon,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          body: SingleChildScrollView(
            child: viewModel.tabs[viewModel.selected],
          ),
          bottomNavigationBar: Theme(
            data: Theme.of(context).copyWith(
              canvasColor: ColorAppEcommerce.darkBlueColor,
            ),
            child: BottomNavigationBar(
              currentIndex: viewModel.selected,
              onTap: (value) => viewModel.changeSelectedIndex(value),
              items: [
                BottomNavigationBarItem(
                  icon: viewModel.selected == 0
                      ? Image.asset(IconImages.homeSelectedIcon)
                      : Image.asset(IconImages.homeIcon),
                  label: "",
                ),
                BottomNavigationBarItem(
                  icon: viewModel.selected == 1
                      ? Image.asset(IconImages.categorySelectedIcon)
                      : Image.asset(IconImages.categoryIcon),
                  label: "",
                ),
                BottomNavigationBarItem(
                  icon: viewModel.selected == 2
                      ? Image.asset(IconImages.favSelectedIcon)
                      : Image.asset(IconImages.favIcon),
                  label: "",
                ),
                BottomNavigationBarItem(
                  icon: viewModel.selected == 3
                      ? Image.asset(IconImages.profileSelectedIcon)
                      : Image.asset(IconImages.profileIcon),
                  label: "",
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}