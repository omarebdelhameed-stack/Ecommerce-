class UpdatePasswordResponseEntity {
  String? statusMsg;
  String? message;
  UserEntity? user;
  String? token;

  UpdatePasswordResponseEntity({
    this.statusMsg,
    this.message,
    this.user,
    this.token,
  });
}

class UserEntity {
  String? id ;
  String? name;
  String? email;
  String? role;

  UserEntity({
    this.id,
    this.name,
    this.email,
    this.role,
  });
}
