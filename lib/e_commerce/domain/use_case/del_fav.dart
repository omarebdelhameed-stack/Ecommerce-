import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/entities/remove_wishlist_response_entity.dart';

import '../failures.dart';
import '../repository/cart_repository.dart';

class DelFav {
  CartRepository cartRepository;
  DelFav(this.cartRepository);
  Future<Either<Failures,RemoveFromWishlistResponseEntity>> invoke(String productId){
    return cartRepository.delWishlist( productId);
  }
}