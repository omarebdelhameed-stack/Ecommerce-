import 'package:dartz/dartz.dart';

import '../../../domain/entities/sign_up_response_entity.dart';
import '../../../domain/failures.dart';

abstract class AuthRemoteDataSource {
  Future<Either<Failures,SignUpResponseEntity>> signUp(String name,String email,
      String phone,String password,String rePassword);
}