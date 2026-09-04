import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/entities/update_user_response_entity.dart';

import '../entities/sign_up_response_entity.dart';
import '../failures.dart';
import '../repository/auth_repository.dart';

class UpdateUserDataUseCase {

  late AuthRepository signUpRepository;

  UpdateUserDataUseCase(this.signUpRepository);

  Future<Either<Failures, UpdateUserDataResponseEntity>> invoke(String name,
      String email, ) {
    return signUpRepository.updateUser(name, email);
  }
}