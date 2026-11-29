import 'package:e_commerce/e_commerce/core/widget/custom_or_brandscategory_widget.dart';
import 'package:e_commerce/e_commerce/data/data_source/remote_data/home_remote_data_source_impl.dart';
import 'package:e_commerce/e_commerce/data/repository/home_repository_impl.dart';
import 'package:e_commerce/e_commerce/domain/use_case/get_all_brands_use_case.dart';
import 'package:e_commerce/e_commerce/domain/use_case/get_all_categories_use_case.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/home%20_tab/cubit/home_states.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/home%20_tab/cubit/home_tab_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';

import '../../../core/resource/app_constants.dart';
import '../../../core/resource/color_app_ecommerce.dart';
import '../../../core/resource/images.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  late final HomeTabViewModel viewModel;
  double? sliderHeight;

  @override
  void initState() {
    super.initState();

    viewModel = HomeTabViewModel(
      getAllBrandsUseCase: GetAllBrandsUseCase(
        homeRepository: HomeRepositoryImpl(
          homeRemoteDataSource: HomeRemoteDataSourceImpl(),
        ),
      ),
      getAllCategoriesUseCase: GetAllCategoriesUseCase(
        homeRepository: HomeRepositoryImpl(
          homeRemoteDataSource: HomeRemoteDataSourceImpl(),
        ),
      ),
    )
      ..getAllCategory()
      ..getAllBrands();
  }

  @override
  Widget build(BuildContext context) {

    sliderHeight ??= MediaQuery.of(context).size.height * 0.2;

    return BlocBuilder<HomeTabViewModel, HomeTabStates>(
      bloc: viewModel,
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.02,
              ),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.04,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    height: sliderHeight,
                    width: double.infinity,
                    child: ImageSlideshow(
                      width: double.infinity,
                      height: sliderHeight!,
                      indicatorColor: ColorAppEcommerce.darkBlueColor,
                      indicatorBackgroundColor: Colors.grey.shade300,
                      autoPlayInterval: 3000,
                      isLoop: true,
                      children: ListImages.shop
                          .map(
                            (image) => SizedBox(
                          width: double.infinity,
                          height: sliderHeight,
                          child: Image.asset(
                            image,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                      )
                          .toList(),
                    ),
                  ),
                ),
              ),

              SizedBox(
                height: MediaQuery.of(context).size.height * 0.02,
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  AppConstants.categories,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: ColorAppEcommerce.darkBlueColor,
                  ),
                ),
              ),

              viewModel.categories.isNotEmpty
                  ? Padding(
                padding: const EdgeInsets.all(8.0),
                   child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.3,
                  width: double.infinity,
                  child: GridView.builder(
                    scrollDirection: Axis.horizontal,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                    itemBuilder: (context, index) {
                      return CustomOrBrandsCategoryWidget(
                          viewModel.categories[index]);
                    },
                    itemCount: viewModel.categories.length,
                  ),
                ),
              )
                  : Center(
                child: CircularProgressIndicator(
                  color: ColorAppEcommerce.darkBlueColor,
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.02,
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  AppConstants.Brands,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: ColorAppEcommerce.darkBlueColor,
                  ),
                ),
              ),
              viewModel.brands.isNotEmpty
                  ? Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.3,
                  width: double.infinity,
                  child: GridView.builder(
                    scrollDirection: Axis.horizontal,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                    itemBuilder: (context, index) {
                      return CustomOrBrandsCategoryWidget(
                          viewModel.brands[index]);
                    },
                    itemCount: viewModel.brands.length,
                  ),
                ),
              )
                  : Center(
                     child: CircularProgressIndicator(
                   color: ColorAppEcommerce.darkBlueColor,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}