
import 'package:e_commerce/e_commerce/domain/entities/sign_in_response_entity.dart' hide UserEntity;

import '../../domain/entities/sign_in_response_entity.dart';

class SignInResponseDto extends SignInResponseEntity {
  SignInResponseDto({
    super.message,
    super.user,
    super.token,
  });

  SignInResponseDto.fromJson(dynamic json) {
    message = json['message'];
    user = json['user'] != null ? UserDto.fromJson(json['user']) : null;
    token = json['token'];
  }


}

class UserDto  extends UserEntity{
  UserDto({
    super.name,
    super.email,
    this.role
  });

  String? role;
  UserDto.fromJson(dynamic json) {
    name = json['name'];
    email = json['email'];
    role = json['role'];

  }



}