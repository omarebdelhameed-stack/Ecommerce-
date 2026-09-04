import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/repository/home_repository.dart';

import '../entities/product_response_entity.dart';
import '../failures.dart';

class GetAllProductUseCase {
  HomeRepository homeRepository;
  GetAllProductUseCase(this.homeRepository);

  Future<Either<Failures, ProductResponseEntity>> invoke(){
    return homeRepository.getAllProduct();
  }


}