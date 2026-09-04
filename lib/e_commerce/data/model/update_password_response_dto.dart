import '../../domain/entities/update_password_response_entity.dart';

class UpdatePasswordResponseDto extends UpdatePasswordResponseEntity {
  UpdatePasswordResponseDto({
    super.statusMsg,
    super.message,
    super.user,
    super.token,
  });

  factory UpdatePasswordResponseDto.fromJson(
      Map<String, dynamic> json,
      ) {
    return UpdatePasswordResponseDto(
      statusMsg: json['statusMsg'],
      message: json['message'],
      user: json['user'] == null
          ? null
          : UserDto.fromJson(json['user']),
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'statusMsg': statusMsg,
      'message': message,
      'user': (user as UserDto?)?.toJson(),
      'token': token,
    };
  }
}

class UserDto extends UserEntity {
  UserDto({
    super.id,
    super.name,
    super.email,
    super.role,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['_id'] ?? json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'role': role,
    };
  }
}
