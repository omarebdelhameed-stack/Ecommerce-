import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/entities/category_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/use_case/get_all_categories_use_case.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/home%20_tab/cubit/home_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/use_case/get_all_brands_use_case.dart';

class HomeTabViewModel extends Cubit<HomeTabStates> {
  GetAllCategoriesUseCase getAllCategoriesUseCase ;
  GetAllBrandsUseCase getAllBrandsUseCase;

  HomeTabViewModel({required this.getAllCategoriesUseCase,required this.getAllBrandsUseCase})
      :super(homeTabInitialState());
  List<CategoryOrBrandsEntity> categories = [];
  void getAllCategory()async{
    emit(CategoriesLoadingState());
   var either = await getAllCategoriesUseCase.invoke();
   either.fold(
   (error){
     emit(CategoriesErrorState(failures: error));

   },
     (response) {
     categories = response.data!;
     emit(CategoriesSuccessState(categoryResponseEntity:response));
     },
   );

  }
  List<CategoryOrBrandsEntity> brands = [];

  void getAllBrands()async{
    emit(brandesLoadingState());
    var either = await getAllBrandsUseCase.invoke();
    either.fold(
          (error){
        emit(brandesErrorState(failures: error));

      },
          (response) {
        brands = response.data!;
        emit(brandesSuccessState(brandsResponseEntity:response));
      },
    );
  }
}