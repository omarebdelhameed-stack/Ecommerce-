
import '../../domain/entities/sign_up_response_entity.dart';

class SignUpResponseDto extends SignUpResponseEntity {
  SignUpResponseDto({
    super.message,
    super.user,
    super.token,
  });

  SignUpResponseDto.fromJson(dynamic json) {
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