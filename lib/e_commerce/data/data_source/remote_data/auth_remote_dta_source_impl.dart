import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/core/resource/app_constants.dart';
import 'package:e_commerce/e_commerce/data/model/sign_in_response_DM.dart';
import 'package:e_commerce/e_commerce/data/model/sign_up_response_DM.dart';
import 'package:e_commerce/e_commerce/data/model/update_user_response_dto.dart';
import 'package:e_commerce/e_commerce/domain/entities/sign_in_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/update_user_response_entity.dart';

import '../../../core/widget/shared_preferences.dart';
import '../../../domain/entities/sign_up_response_entity.dart';
import '../../../domain/failures.dart';
import '../../../domain/repository/auth_repository.dart';
import '../../api_manager.dart';
import '../../end_point.dart';
import 'auth_remote_data_source.dart';


class AuthRemoteDataSourceImpl implements AuthRemoteDataSource{

  @override
  Future<Either<Failures, SignUpResponseDto>> signUp(String name, String email,
      String phone, String password, String rePassword)async {
    // TODO: implement signUp
    ApiManager apiManager = ApiManager();
    var checkConnectivity = await Connectivity().checkConnectivity();
    if (checkConnectivity != ConnectivityResult.none) {
      var response = await apiManager.postData(
          "${endPoint.signUp}",
          body: {
            "name": name,
            "email":email,
            "password":password,
            "rePassword":rePassword,
            "phone":phone,

      }
      );
      print('RAW SIGNUP RESPONSE (${response.statusCode}): ${response.data}');
      var signUpResponse = SignUpResponseDto.fromJson(response.data);

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return Right(signUpResponse);
      } else {
        return Left(ServerError(errorMessage: signUpResponse.message!));
      }
    } else {
      return Left(NetworkError(errorMessage: AppConstants.noInternet));
    }
  }

  @override
  Future<Either<Failures, SignInResponseDto>> signIn(String email, String password)async {
    // TODO: implement signIn
    ApiManager apiManager = ApiManager();
    var checkConnectivity = await Connectivity().checkConnectivity();
    if (checkConnectivity != ConnectivityResult.none) {
      var response = await apiManager.postData(
          "${endPoint.signIn}",
          body: {
        "password": password,
        "email": email,
      }
      );

      var signInResponse = SignInResponseDto.fromJson(response.data);

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return Right(signInResponse);
      } else {
        return Left(ServerError(errorMessage: signInResponse.message!));
      }
    } else {
      return Left(NetworkError(errorMessage: AppConstants.noInternet));
    }
  }

  @override
  Future<Either<Failures, UpdateUserResponseDto>> updateUser(String email, String name)async {
    // TODO: implement updateUser
    ApiManager apiManager = ApiManager();
    var checkConnectivity = await Connectivity().checkConnectivity();
    var token = SharedPreferencesUtils.getData('token');
    if (checkConnectivity != ConnectivityResult.none) {
      var response = await apiManager.updateData(
          "${endPoint.updateUserData}",
          headers: {
            "token": token.toString()
          }, body: {
        "name": name,
        "email": email,
      }
      );

      var updateResponse = UpdateUserResponseDto.fromJson(response.data);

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