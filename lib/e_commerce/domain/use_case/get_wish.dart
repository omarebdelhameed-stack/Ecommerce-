import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/entities/get_wishlist_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/repository/cart_repository.dart';
import 'package:e_commerce/e_commerce/domain/repository/home_repository.dart';

import '../entities/product_response_entity.dart';
import '../failures.dart';

class GetWish {
  CartRepository cartRepository;
  GetWish(this.cartRepository);

  Future<Either<Failures, GetWishlistResponseEntity>> invoke(){
    return cartRepository.getToWishlist();
  }


}