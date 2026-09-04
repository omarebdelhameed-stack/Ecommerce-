import 'package:dartz/dartz.dart';

import '../../../domain/entities/sign_in_response_entity.dart';
import '../../../domain/entities/sign_up_response_entity.dart';
import '../../../domain/entities/update_user_response_entity.dart';
import '../../../domain/failures.dart';

abstract class AuthRemoteDataSource {
  Future<Either<Failures,SignUpResponseEntity>> signUp(String name,String email,
      String phone,String password,String rePassword);

  Future<Either<Failures,SignInResponseEntity>> signIn(String email,
      String password);
  @override
  Future<Either<Failures, UpdateUserDataResponseEntity>> updateUser(String email, String name);
}