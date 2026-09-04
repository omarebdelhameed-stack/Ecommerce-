import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/entities/add_to_cart_response_entity.dart';

import '../failures.dart';
import '../repository/home_repository.dart';

class AddCart {
  HomeRepository homeRepository;
  AddCart({required this.homeRepository});

  Future<Either<Failures, AddToCartResponseEntity>> invoke(String productID){
    return homeRepository.addToCart(productID);
  }

}