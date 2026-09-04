import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/data/data_source/remote_data/home_remote_data_source.dart';
import 'package:e_commerce/e_commerce/domain/entities/add_to_cart_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/category_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/failures.dart';
import 'package:e_commerce/e_commerce/domain/repository/home_repository.dart';

import '../../domain/entities/add_to_wishlist_response_entity.dart';
import '../../domain/entities/product_response_entity.dart';

class HomeRepositoryImpl implements HomeRepository {
HomeRemoteDataSource homeRemoteDataSource;
HomeRepositoryImpl({required this.homeRemoteDataSource});
  @override
  Future<Either<Failures, CategoryOrBrandsResponseEntity>> getAllCategories()async {

    var either = await homeRemoteDataSource.getAllCategories();
   return either.fold((error) => Left(error) ,

        (response) => Right(response) ,
    );
  }

  @override
  Future<Either<Failures, CategoryOrBrandsResponseEntity>> getAllBrands()async {
      var either = await homeRemoteDataSource.getAllBrands();
      return either.fold((error) => Left(error) ,
            (response) => Right(response) ,
      );
  }

  @override
  Future<Either<Failures, ProductResponseEntity>> getAllProduct() async{
    var either = await homeRemoteDataSource.getAllProduct();
    return either.fold((error) => Left(error) ,
          (response) => Right(response) ,
    );
  }

  @override
  Future<Either<Failures, AddToCartResponseEntity>> addToCart(String productID)async {
    // TODO: implement addToCart
    var either = await homeRemoteDataSource.addToCart(productID);
    return either.fold((error) => Left(error) ,
          (response) => Right(response) ,
    );
  }

  @override
  Future<Either<Failures, AddToWishlistResponseEntity>> addToWishlist(String productID)async {
    // TODO: implement addToWishlist
    var either = await homeRemoteDataSource.addToWishlist(productID);
    return either.fold((error) => Left(error) ,
          (response) => Right(response) ,
    );
  }




}