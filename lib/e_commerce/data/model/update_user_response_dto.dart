
import '../../domain/entities/update_user_response_entity.dart';

class UpdateUserResponseDto extends UpdateUserDataResponseEntity {
  UpdateUserResponseDto({
    super.message,
    super.user,
  });

  factory UpdateUserResponseDto.fromJson(Map<String, dynamic> json) {
    return UpdateUserResponseDto(
      message: json['message'],
      user: json['user'] == null
          ? null
          : UserDto.fromJson(json['user']),
    );
  }


}

class UserDto extends UserEntity {
  UserDto({
    super.name,
    super.email,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      name: json['name'],
      email: json['email'],
    );
  }

}