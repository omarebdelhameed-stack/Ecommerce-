import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/entities/get_cart_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/failures.dart';
import 'package:e_commerce/e_commerce/domain/repository/cart_repository.dart';

 class UpdateCartUseCase {

  CartRepository cartRepository;
 UpdateCartUseCase(this.cartRepository);
 Future<Either<Failures,GetCartResponseEntity>> invoke(String productId,int count){
  return cartRepository.updateCart( productId,count);
 }
}