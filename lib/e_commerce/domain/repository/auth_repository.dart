import 'package:dartz/dartz.dart';
import '../entities/sign_up_response_entity.dart';
import '../failures.dart';

abstract class AuthRepository {
 Future<Either<Failures,SignUpResponseEntity>> signUp(String name,String email,
     String phone,String password,String rePassword);
}