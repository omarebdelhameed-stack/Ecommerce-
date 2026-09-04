import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/data/data_source/remote_data/cart_data_source.dart';
import 'package:e_commerce/e_commerce/domain/entities/get_all_users_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/get_cart_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/remove_wishlist_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/update_password_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/failures.dart';
import 'package:e_commerce/e_commerce/domain/repository/cart_repository.dart';

import '../../domain/entities/get_wishlist_response_entity.dart';

 class CartRepositoryImpl implements CartRepository {
  CartDataSource cartDataSource;
  CartRepositoryImpl(this.cartDataSource);
  @override
  Future<Either<Failures, GetCartResponseEntity>> getCart()async {
    // TODO: implement getCart
   var either = await cartDataSource.getCart();
   return either.fold(
       (error) => Left(error) ,
       (response) => Right(response) ,
   );
  }

  @override
  Future<Either<Failures, GetCartResponseEntity>> delCart(String productId) async{
    // TODO: implement delCart
   var either = await cartDataSource.delCart(productId);
   return either.fold(
        (error) => Left(error) ,
        (response) => Right(response) ,
   );
  }

  @override
  Future<Either<Failures, GetCartResponseEntity>> updateCart(String productId ,int count)async {
    // TODO: implement updateCart
   var either = await cartDataSource.updateCart(productId,count);
   return either.fold(
        (error) => Left(error) ,
        (response) => Right(response) ,
   );
  }


  Future<Either<Failures, GetWishlistResponseEntity>> getToWishlist()async {
   // TODO: implement updateCart
   var either = await cartDataSource.getToWishlist();
   return either.fold(
        (error) => Left(error) ,
        (response) => Right(response) ,
   );
  }

  @override
  Future<Either<Failures, RemoveFromWishlistResponseEntity>> delWishlist(String productID)async {
    // TODO: implement delWishlist
   var either = await cartDataSource.delWishlist(productID);
   return either.fold(
        (error) => Left(error) ,
        (response) => Right(response) ,
   );
  }

  @override
  Future<Either<Failures, GetAllUsersResponseEntity>> getUser()async {
    // TODO: implement getUser
   var either = await cartDataSource.getUser();
   return either.fold(
        (error) => Left(error) ,
        (response) => Right(response) ,
   );
  }

  @override
  Future<Either<Failures, UpdatePasswordResponseEntity>> changePassword(String currentPassword,
      String password, String rePassword)async {
    // TODO: implement changePassword
   var either = await cartDataSource.changePassword(currentPassword, password, rePassword);
   return either.fold(
        (error) => Left(error) ,
        (response) => Right(response) ,
   );
  }


 }


