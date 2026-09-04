import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/entities/add_to_cart_response_entity.dart';

import '../entities/add_to_wishlist_response_entity.dart';
import '../failures.dart';
import '../repository/home_repository.dart';

class AddWishList {
  HomeRepository homeRepository;
  AddWishList({required this.homeRepository});

  Future<Either<Failures, AddToWishlistResponseEntity>> invoke(String productID){
    return homeRepository.addToWishlist(productID);
  }

}