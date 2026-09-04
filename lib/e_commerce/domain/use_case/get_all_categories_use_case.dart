
import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/repository/home_repository.dart';

import '../entities/category_response_entity.dart' show CategoryOrBrandsResponseEntity;
import '../failures.dart';

class GetAllCategoriesUseCase {
  HomeRepository homeRepository;
  GetAllCategoriesUseCase({required this.homeRepository});

  Future<Either<Failures, CategoryOrBrandsResponseEntity>> invoke(){
   return homeRepository.getAllCategories();
  }

}