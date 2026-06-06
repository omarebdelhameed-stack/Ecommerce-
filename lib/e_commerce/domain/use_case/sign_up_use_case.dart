
import 'package:dartz/dartz.dart';

import '../entities/sign_up_response_entity.dart';
import '../failures.dart';
import '../repository/auth_repository.dart';

class SignUpUseCase {
  AuthRepository signUpRepository;
  SignUpUseCase({required this.signUpRepository});

  Future<Either<Failures, SignUpResponseEntity>> invoke(String name,String email, String phone,String password,String rePassword){
    return signUpRepository.signUp(name, email, phone, password, rePassword);
  }
}