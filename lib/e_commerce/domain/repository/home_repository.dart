import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/entities/add_to_cart_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/category_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/product_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/failures.dart';

import '../entities/add_to_wishlist_response_entity.dart';

abstract class HomeRepository {

  Future<Either<Failures,CategoryOrBrandsResponseEntity>> getAllCategories();

  Future<Either<Failures,CategoryOrBrandsResponseEntity>> getAllBrands();

  Future<Either<Failures,ProductResponseEntity>> getAllProduct();
  Future<Either<Failures,AddToCartResponseEntity>> addToCart(String productID);
  Future<Either<Failures,AddToWishlistResponseEntity>> addToWishlist(String productID);



}