

import 'package:dartz/dartz.dart';

import '../entities/category_response_entity.dart';
import '../failures.dart';
import '../repository/home_repository.dart';

class GetAllBrandsUseCase {
  HomeRepository homeRepository;
  GetAllBrandsUseCase({required this.homeRepository});

  Future<Either<Failures, CategoryOrBrandsResponseEntity>> invoke(){
   return homeRepository.getAllBrands();
  }

}