import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/entities/sign_in_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/update_user_response_entity.dart';

import '../../domain/entities/sign_up_response_entity.dart';
import '../../domain/failures.dart';
import '../../domain/repository/auth_repository.dart';
import '../data_source/remote_data/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository{
  AuthRemoteDataSource authRemoteDataSource;
  AuthRepositoryImpl({required this.authRemoteDataSource});
  @override
  Future<Either<Failures, SignUpResponseEntity>> signUp(String name, String email,
      String phone, String password, String rePassword)async {
    // TODO: implement signUp
    var either = await authRemoteDataSource.signUp(name, email, phone, password, rePassword);
    return  either.fold(
          (failures) => Left(failures),
          (response) => Right(response),
    );

  }

  @override
  Future<Either<Failures, SignInResponseEntity>> signIn(String email, String password)async {
    // TODO: implement signIn
    var either = await authRemoteDataSource.signIn( email,  password, );
    return  either.fold(
          (failures) => Left(failures),
          (response) => Right(response),
    );  }

  @override
  @override
  Future<Either<Failures, UpdateUserDataResponseEntity>> updateUser(String email, String name)async {
    var either = await authRemoteDataSource.updateUser(name, email);
    return  either.fold(
          (failures) => Left(failures),
          (response) => Right(response),
    );  }

}