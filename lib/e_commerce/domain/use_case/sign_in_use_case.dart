
import 'package:dartz/dartz.dart';

import '../entities/sign_in_response_entity.dart';
import '../entities/sign_up_response_entity.dart';
import '../failures.dart';
import '../repository/auth_repository.dart';

class SignInUseCase {
  AuthRepository signInRepository;
  SignInUseCase({required this.signInRepository});

  Future<Either<Failures, SignInResponseEntity>> invoke(String email, String password){
    return signInRepository.signIn(email, password);
  }
}