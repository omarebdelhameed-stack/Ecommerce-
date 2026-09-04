import 'package:dartz/dartz.dart';

import '../../../domain/entities/add_to_cart_response_entity.dart';
import '../../../domain/entities/add_to_wishlist_response_entity.dart';
import '../../../domain/entities/category_response_entity.dart';
import '../../../domain/entities/product_response_entity.dart';
import '../../../domain/failures.dart';

abstract class HomeRemoteDataSource {

  Future<Either<Failures,CategoryOrBrandsResponseEntity>> getAllCategories();
  Future<Either<Failures,CategoryOrBrandsResponseEntity>> getAllBrands();
  Future<Either<Failures,ProductResponseEntity>> getAllProduct();
  Future<Either<Failures,AddToCartResponseEntity>> addToCart(String productID);
  Future<Either<Failures,AddToWishlistResponseEntity>> addToWishlist(String productID);



}