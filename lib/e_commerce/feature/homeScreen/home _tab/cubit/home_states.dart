import 'package:e_commerce/e_commerce/domain/entities/category_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/failures.dart';





abstract class HomeTabStates {}


 class homeTabInitialState extends HomeTabStates {}
class CategoriesLoadingState extends HomeTabStates {}
class CategoriesErrorState extends HomeTabStates {
 Failures failures ;
 CategoriesErrorState({required this.failures});
}
class CategoriesSuccessState extends HomeTabStates {
 CategoryOrBrandsResponseEntity categoryResponseEntity;
 CategoriesSuccessState({required this.categoryResponseEntity});
}



class brandesLoadingState extends HomeTabStates {}
class brandesErrorState extends HomeTabStates {
 Failures failures ;
 brandesErrorState({required this.failures});
}

class brandesSuccessState extends HomeTabStates {
 CategoryOrBrandsResponseEntity brandsResponseEntity;
 brandesSuccessState({required this.brandsResponseEntity});
}
