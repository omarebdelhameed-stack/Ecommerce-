import 'package:e_commerce/e_commerce/domain/entities/get_cart_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/get_wishlist_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/remove_wishlist_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/failures.dart';

abstract class WishState {}

class InitialWishState extends WishState {}

class loadingGetWishState extends WishState {}


class successGetWishState extends WishState {
  GetWishlistResponseEntity getWishlistResponseEntity;
  successGetWishState(this.getWishlistResponseEntity);
}


class errorGetWishState extends WishState {
  Failures failures ;
  errorGetWishState(this.failures);
}

class loadingDelWishState extends WishState {}


class successDelWishState extends WishState {
  RemoveFromWishlistResponseEntity removeFromWishlistResponseEntity;
  successDelWishState(this.removeFromWishlistResponseEntity);
}


class errorDelWishState extends WishState {
  Failures failures ;
  errorDelWishState(this.failures);
}

