import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/data/data_source/remote_data/cart_data_source.dart';
import 'package:e_commerce/e_commerce/data/model/get_all_users_response_dto.dart';
import 'package:e_commerce/e_commerce/data/model/get_cart_response_dto.dart';
import 'package:e_commerce/e_commerce/data/model/get_wishlist_response_dto.dart';
import 'package:e_commerce/e_commerce/data/model/update_password_response_dto.dart';
import 'package:e_commerce/e_commerce/domain/entities/get_all_users_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/get_cart_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/get_wishlist_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/update_password_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/failures.dart';

import '../../../core/resource/app_constants.dart';
import '../../../core/widget/shared_preferences.dart';
import '../../../domain/entities/remove_wishlist_response_entity.dart';
import '../../api_manager.dart';
import '../../end_point.dart';
import '../../model/remove_wishlist_response_dto.dart';

 class CartDataSourceImpl implements CartDataSource {
   @override
   Future<Either<Failures, GetCartResponseDto>> getCart() async {
     // TODO: implement getCart
     ApiManager apiManager = ApiManager();
     var checkConnectivity = await Connectivity().checkConnectivity();
     var token = SharedPreferencesUtils.getData('token');
     if (checkConnectivity != ConnectivityResult.none) {
       var response = await apiManager.getData(endPoint.addToCart,
           headers: {
             "token": token.toString()
           });

       var CartResponse = GetCartResponseDto.fromJson(response.data);

       if (response.statusCode! >= 200 && response.statusCode! < 300) {
         return Right(CartResponse);
       } else {
         return Left(ServerError(errorMessage: CartResponse.message!));
       }
     } else {
       return Left(NetworkError(errorMessage: AppConstants.noInternet));
     }
   }

   @override
   Future<Either<Failures, GetCartResponseDto>> delCart(
       String productId) async {
     // TODO: implement delCart
     ApiManager apiManager = ApiManager();
     var checkConnectivity = await Connectivity().checkConnectivity();
     var token = SharedPreferencesUtils.getData('token');
     if (checkConnectivity != ConnectivityResult.none) {
       var response = await apiManager.delData(
           "${endPoint.addToCart}/$productId",
           headers: {
             "token": token.toString()
           });

       var delResponse = GetCartResponseDto.fromJson(response.data);

       if (response.statusCode! >= 200 && response.statusCode! < 300) {
         return Right(delResponse);
       } else {
         return Left(ServerError(errorMessage: delResponse.message!));
       }
     } else {
       return Left(NetworkError(errorMessage: AppConstants.noInternet));
     }
   }

   @override
   Future<Either<Failures, GetCartResponseDto>> updateCart(String productId,
       int count) async {
     // TODO: implement updateCart
     ApiManager apiManager = ApiManager();
     var checkConnectivity = await Connectivity().checkConnectivity();
     var token = SharedPreferencesUtils.getData('token');
     if (checkConnectivity != ConnectivityResult.none) {
       var response = await apiManager.updateData(
           "${endPoint.addToCart}/$productId",
           headers: {
             "token": token.toString()
           }, body: {
         "count": "$count"
       }
       );

       var updateResponse = GetCartResponseDto.fromJson(response.data);

       if (response.statusCode! >= 200 && response.statusCode! < 300) {
         return Right(updateResponse);
       } else {
         return Left(ServerError(errorMessage: updateResponse.message!));
       }
     } else {
       return Left(NetworkError(errorMessage: AppConstants.noInternet));
     }
   }

   @override
   Future<Either<Failures, GetWishlistResponseEntity>> getToWishlist() async {
     // TODO: implement getToWishlist
     ApiManager apiManager = ApiManager();
     var checkConnectivity = await Connectivity().checkConnectivity();
     var token = SharedPreferencesUtils.getData('token');
     if (checkConnectivity != ConnectivityResult.none) {
       var response = await apiManager.getData(endPoint.addToWishlist,
           headers: {
             "token": token.toString()
           },
       );

       var getWishResponse = GetWishlistResponseDto.fromJson(response.data);

       if (response.statusCode! >= 200 && response.statusCode! < 300) {
         return Right(getWishResponse);
       } else {
         return Left(ServerError(errorMessage: getWishResponse.message!));
       }
     } else {
       return Left(NetworkError(errorMessage: AppConstants.noInternet));
     }
   }

  @override
  Future<Either<Failures, RemoveFromWishlistResponseEntity>> delWishlist(String productId)async {
    // TODO: implement delWishlist
    ApiManager apiManager = ApiManager();
    var checkConnectivity = await Connectivity().checkConnectivity();
    var token = SharedPreferencesUtils.getData('token');
    if (checkConnectivity != ConnectivityResult.none) {
      var response = await apiManager.delData(
          "${endPoint.addToWishlist}/$productId",
          headers: {
            "token": token.toString()
          });

      var delResponse = RemoveFromWishlistResponseDto.fromJson(response.data);

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return Right(delResponse);
      } else {
        return Left(ServerError(errorMessage: delResponse.message!));
      }
    } else {
      return Left(NetworkError(errorMessage: AppConstants.noInternet));
    }
  }

   @override
   Future<Either<Failures, GetAllUsersResponseDto>> getUser()async{
     // TODO: implement getUser
     ApiManager apiManager = ApiManager();
     var checkConnectivity = await Connectivity().checkConnectivity();
     var token = SharedPreferencesUtils.getData('token');
     if (checkConnectivity != ConnectivityResult.none) {
       var response = await apiManager.getData(endPoint.allUser,
           queryParameters: {
             "limit": 100
           },
           headers: {
             "token": token.toString()
           });

       var userResponse = GetAllUsersResponseDto.fromJson(response.data);

       if (response.statusCode! >= 200 && response.statusCode! < 300) {
         return Right(userResponse);
       } else {
         return Left(ServerError(errorMessage: userResponse.message!));
       }
     } else {
       return Left(NetworkError(errorMessage: AppConstants.noInternet));
     }
   }
  @override
  Future<Either<Failures, UpdatePasswordResponseDto>> changePassword(String currentPassword,
      String password, String rePassword)async {
    // TODO: implement changePassword
    ApiManager apiManager = ApiManager();
    var checkConnectivity = await Connectivity().checkConnectivity();
    var token = SharedPreferencesUtils.getData('token');
    if (checkConnectivity != ConnectivityResult.none) {
      var response = await apiManager.updateData(
          "${endPoint.changePassword}",
          headers: {
            "token": token.toString()
          }, body: {
        "currentPassword": currentPassword,
        "password": password,
        "rePassword": rePassword,
      }
      );

      var updateResponse = UpdatePasswordResponseDto.fromJson(response.data);

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return Right(updateResponse);
      } else {
        return Left(ServerError(errorMessage: updateResponse.message!));
      }
    } else {
      return Left(NetworkError(errorMessage: AppConstants.noInternet));
    }
   }
 }



