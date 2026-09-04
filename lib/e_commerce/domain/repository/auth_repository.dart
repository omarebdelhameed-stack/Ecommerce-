import 'package:dartz/dartz.dart';
import 'package:e_commerce/e_commerce/domain/entities/sign_in_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/update_user_response_entity.dart';
import '../entities/sign_up_response_entity.dart';
import '../failures.dart';

abstract class AuthRepository {
 Future<Either<Failures,SignUpResponseEntity>> signUp(String name,String email,
     String phone,String password,String rePassword);
 Future<Either<Failures,SignInResponseEntity>> signIn(String email,
    String password);
 @override
 Future<Either<Failures, UpdateUserDataResponseEntity>> updateUser(String email, String name);
}