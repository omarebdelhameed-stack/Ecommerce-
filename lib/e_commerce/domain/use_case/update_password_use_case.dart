import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/entities/update_password_response_entity.dart';

import '../failures.dart';
import '../repository/cart_repository.dart';

class UpdatePasswordUseCase {
  CartRepository cartRepository;
  UpdatePasswordUseCase(this.cartRepository);
  Future<Either<Failures,UpdatePasswordResponseEntity>> invoke(String currentPassword, String password,
      String rePassword,){
    return cartRepository.changePassword(currentPassword, password, rePassword);
  }
}