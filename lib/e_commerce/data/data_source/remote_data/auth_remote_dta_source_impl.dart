import 'package:dartz/dartz.dart';

import '../../../domain/entities/sign_up_response_entity.dart';
import '../../../domain/failures.dart';
import '../../../domain/repository/auth_repository.dart';
import 'auth_remote_data_source.dart';


class AuthRemoteDataSourceImpl implements AuthRemoteDataSource{
  AuthRepository authRepository;
  AuthRemoteDataSourceImpl({required this.authRepository});
  @override
  Future<Either<Failures, SignUpResponseEntity>> signUp(String name,
      String email, String phone, String password, String rePassword) {
    // TODO: implement signUp
    return authRepository.signUp(name, email, phone, password, rePassword);
  }

}