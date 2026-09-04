import 'package:e_commerce/e_commerce/domain/entities/add_to_cart_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/add_to_wishlist_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/product_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/failures.dart';

abstract class ProductState {}


 class ProductInitialState extends ProductState {}

 class ProductLoadingState extends ProductState  {}


 class ProductErrorState extends ProductState  {
 Failures failures;
 ProductErrorState(this.failures);
}


class ProductSuccessState extends ProductState  {
 ProductResponseEntity productResponseEntity;
 ProductSuccessState(this.productResponseEntity);
}

class AddToCartLoadingState extends ProductState  {}

class AddToCartErrorState extends ProductState  {
 Failures failures;
 AddToCartErrorState(this.failures);
}


class AddToCartSuccessState extends ProductState  {
 AddToCartResponseEntity addToCartResponseEntity;

 AddToCartSuccessState(this.addToCartResponseEntity);
}

class AddToWishLoadingState extends ProductState  {}

class AddToWishErrorState extends ProductState  {
 Failures failures;
 AddToWishErrorState(this.failures);
}


class AddToWishSuccessState extends ProductState  {
 AddToWishlistResponseEntity addToWishlistResponseEntity;

 AddToWishSuccessState(this.addToWishlistResponseEntity);
}