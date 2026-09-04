import 'package:e_commerce/e_commerce/domain/entities/get_cart_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/failures.dart';

abstract class CartState {}

class InitialGetCartState extends CartState {}

class loadingGetCartState extends CartState {}


class successGetCartState extends CartState {
  GetCartResponseEntity getCartResponseEntity;
  successGetCartState(this.getCartResponseEntity);
}


class errorGetCartState extends CartState {
  Failures failures ;
  errorGetCartState(this.failures);
}

class loadingDelCartState extends CartState {}


class successDelCartState extends CartState {
  GetCartResponseEntity getCartResponseEntity;
  successDelCartState(this.getCartResponseEntity);
}


class errorDelCartState extends CartState {
  Failures failures ;
  errorDelCartState(this.failures);
}

class loadingUpdateCartState extends CartState {}


class successUpdateCartState extends CartState {
  GetCartResponseEntity getCartResponseEntity;
  successUpdateCartState(this.getCartResponseEntity);
}


class errorUpdateState extends CartState {
  Failures failures ;
  errorUpdateState(this.failures);
}
