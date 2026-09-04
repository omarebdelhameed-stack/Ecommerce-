import 'package:e_commerce/e_commerce/core/widget/custom_or_brandscategory_widget.dart';
import 'package:e_commerce/e_commerce/data/data_source/remote_data/home_remote_data_source_impl.dart';
import 'package:e_commerce/e_commerce/data/repository/home_repository_impl.dart';
import 'package:e_commerce/e_commerce/domain/use_case/get_all_brands_use_case.dart';
import 'package:e_commerce/e_commerce/domain/use_case/get_all_categories_use_case.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/home%20_tab/cubit/home_states.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/home%20_tab/cubit/home_tab_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/resource/app_constants.dart';
import '../../../core/resource/color_app_ecommerce.dart';
import '../../../core/resource/images.dart';

class HomeTab extends StatelessWidget {
  HomeTabViewModel viewModel = HomeTabViewModel(
    getAllBrandsUseCase: GetAllBrandsUseCase(homeRepository:HomeRepositoryImpl(
        homeRemoteDataSource: HomeRemoteDataSourceImpl()) ),
      getAllCategoriesUseCase: GetAllCategoriesUseCase(
          homeRepository: HomeRepositoryImpl(
              homeRemoteDataSource: HomeRemoteDataSourceImpl())));

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeTabViewModel,HomeTabStates> (
      bloc: viewModel..getAllCategory()..getAllBrands(),
      builder:(context, state){
        return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: MediaQuery
                    .of(context)
                    .size
                    .height * 0.02,),
                Container(
                  height: MediaQuery
                      .of(context)
                      .size
                      .height * 0.2,
                  width: MediaQuery
                      .of(context)
                      .size
                      .width * 0.5,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return Row(
                        children: [
                          SizedBox(width: MediaQuery
                              .of(context)
                              .size
                              .width * 0.04),
                          Container(
                            height: MediaQuery
                                .of(context)
                                .size
                                .height * 0.2,
                            width: MediaQuery
                                .of(context)
                                .size
                                .width * 0.85,
                            margin: EdgeInsets.only(right: 8),
                            child: ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(12),
                              child: Image.asset(ListImages.shop[index],
                                height: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.2,
                                width: MediaQuery
                                    .of(context)
                                    .size
                                    .width * 0.85,
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          SizedBox(width: MediaQuery
                              .of(context)
                              .size
                              .width * 0.04),
                        ],
                      );
                    },
                    itemCount: ListImages.shop.length,
                  ),
                ),
                SizedBox(height: MediaQuery
                    .of(context)
                    .size
                    .height * 0.02,),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(AppConstants.categories,
                    style: Theme
                        .of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(
                        color: ColorAppEcommerce.darkBlueColor
                    ),
                  ),
                ),

                viewModel.categories.isNotEmpty
                    ?
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: MediaQuery
                        .of(context)
                        .size
                        .height * 0.3,
                    width: double.infinity,
                    child: GridView.builder(
                      scrollDirection: Axis.horizontal,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2
                      ),
                      itemBuilder: (context, index) {
                        return CustomOrBrandsCategoryWidget(viewModel.categories[index]);
                      },
                      itemCount: viewModel.categories.length,
                    ),
                  ),
                ):Center(
                  child: CircularProgressIndicator(
                    color: ColorAppEcommerce.darkBlueColor,
                  ),
                ),
                SizedBox(height: MediaQuery
                    .of(context)
                    .size
                    .height * 0.02,),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(AppConstants.Brands,
                    style: Theme
                        .of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(
                        color: ColorAppEcommerce.darkBlueColor
                    ),
                  ),
                ),
                viewModel.brands.isNotEmpty
                ?
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: MediaQuery
                        .of(context)
                        .size
                        .height * 0.3,
                    width: double.infinity,
                    child: GridView.builder(
                      scrollDirection: Axis.horizontal,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2
                      ),
                      itemBuilder: (context, index) {
                        return CustomOrBrandsCategoryWidget(viewModel.brands[index]);
                      },
                      itemCount: viewModel.brands.length,
                    ),
                  ),
                ):Center(
                  child: CircularProgressIndicator(
                    color: ColorAppEcommerce.darkBlueColor,
                  ),
                ),
              ],

            ),
        );
      }
    );
  }
}
