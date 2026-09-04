import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/entities/get_all_users_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/get_cart_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/failures.dart';

import '../../../domain/entities/get_wishlist_response_entity.dart';
import '../../../domain/entities/remove_wishlist_response_entity.dart';
import '../../../domain/entities/update_password_response_entity.dart';

abstract class CartDataSource {

 Future<Either<Failures,GetCartResponseEntity>> getCart();
 Future<Either<Failures,GetCartResponseEntity>> delCart(String productId);
 Future<Either<Failures,GetCartResponseEntity>> updateCart(String productId,int count);
 Future<Either<Failures,GetWishlistResponseEntity>> getToWishlist();
 Future<Either<Failures,RemoveFromWishlistResponseEntity>> delWishlist(String productId);
 Future<Either<Failures,GetAllUsersResponseEntity>> getUser();
 Future<Either<Failures,UpdatePasswordResponseEntity>> changePassword(String currentPassword, String password,
     String rePassword,);



}