import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/entities/get_all_users_response_entity.dart';

import '../failures.dart';
import '../repository/cart_repository.dart';
class GetAllUsers {
  CartRepository cartRepository;
  GetAllUsers(this.cartRepository);

  Future<Either<Failures, GetAllUsersResponseEntity>> invoke(){
    return cartRepository.getUser();
  }

}