class UpdateUserDataResponseEntity {
  String? message;
  UserEntity? user;

  UpdateUserDataResponseEntity({
    this.message,
    this.user,
  });
}

class UserEntity {
  String? name;
  String? email;

  UserEntity({
    this.name,
    this.email,
  });
}