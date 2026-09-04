import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/core/widget/shared_preferences.dart';
import 'package:e_commerce/e_commerce/data/api_manager.dart';
import 'package:e_commerce/e_commerce/data/data_source/remote_data/home_remote_data_source.dart';
import 'package:e_commerce/e_commerce/data/end_point.dart';
import 'package:e_commerce/e_commerce/data/model/add_to_cart_response_dto.dart';
import 'package:e_commerce/e_commerce/data/model/category_respons_dto.dart';
import 'package:e_commerce/e_commerce/data/model/product_response_dto.dart';
import 'package:e_commerce/e_commerce/domain/entities/add_to_cart_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/add_to_wishlist_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/failures.dart';

import '../../../core/resource/app_constants.dart';
import '../../model/add_to_wishlist_response_dto.dart';

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  @override
  Future<Either<Failures, CategoryOrBrandsResponseDto>> getAllCategories() async {
    ApiManager apiManager = ApiManager();
    var checkConnectivity = await Connectivity().checkConnectivity();
    if (checkConnectivity != ConnectivityResult.none) {
      var response = await apiManager.getData(endPoint.allCategory);

      var categoryResponse = CategoryOrBrandsResponseDto.fromJson(response.data);

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return Right(categoryResponse);
      } else {
        return Left(ServerError(errorMessage: categoryResponse.message!));
      }
    } else {
      return Left(NetworkError(errorMessage: AppConstants.noInternet));
    }
  }

  @override
  Future<Either<Failures, CategoryOrBrandsResponseDto>> getAllBrands()async {
    ApiManager apiManager = ApiManager();
    var checkConnectivity = await Connectivity().checkConnectivity();
    if (checkConnectivity != ConnectivityResult.none) {
      var response = await apiManager.getData(endPoint.allBrand);

      var brandResponse = CategoryOrBrandsResponseDto.fromJson(response.data);

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return Right(brandResponse);
      } else {
        return Left(ServerError(errorMessage: brandResponse.message!));
      }
    } else {
      return Left(NetworkError(errorMessage: AppConstants.noInternet));
    }
  }

  @override
  Future<Either<Failures, ProductResponseDto>> getAllProduct()async {
    ApiManager apiManager = ApiManager();
    var checkConnectivity = await Connectivity().checkConnectivity();
    if (checkConnectivity != ConnectivityResult.none) {
      var response = await apiManager.getData(endPoint.allProducts);

      var productResponse = ProductResponseDto.fromJson(response.data);

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return Right(productResponse);
      } else {
        return Left(ServerError(errorMessage: productResponse.message!));
      }
    } else {
      return Left(NetworkError(errorMessage: AppConstants.noInternet));
    }
  }

  @override
  Future<Either<Failures, AddToCartResponseDto>> addToCart(String productID)async {
    // TODO: implement addToCart
    ApiManager apiManager = ApiManager();
    var checkConnectivity = await Connectivity().checkConnectivity();
    var token = SharedPreferencesUtils.getData('token',);
    if (checkConnectivity != ConnectivityResult.none) {
      var response = await apiManager.postData(endPoint.addToCart,body: {
        "productId":productID,
      },headers: {
        "token":token.toString()
      }
      );

      var addToCartResponse = AddToCartResponseDto.fromJson(response.data);

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return Right(addToCartResponse);
      } else {
        return Left(ServerError(errorMessage: addToCartResponse.message!));
      }
    } else {
      return Left(NetworkError(errorMessage: AppConstants.noInternet));
    }
  }

  @override
  Future<Either<Failures, AddToWishlistResponseEntity>> addToWishlist(String productID)async {
    // TODO: implement addToWishlist
    ApiManager apiManager = ApiManager();
    var checkConnectivity = await Connectivity().checkConnectivity();
    var token = SharedPreferencesUtils.getData('token',);
    if (checkConnectivity != ConnectivityResult.none) {
      var response = await apiManager.postData(endPoint.addToWishlist,body: {
        "productId":productID,
      },headers: {
        "token":token.toString()
      }
      );

      var addToWishlistResponse = AddToWishlistResponseDto.fromJson(response.data);

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return Right(addToWishlistResponse);
      } else {
        return Left(ServerError(errorMessage: addToWishlistResponse.message!));
      }
    } else {
      return Left(NetworkError(errorMessage: AppConstants.noInternet));
    }
  }
}
