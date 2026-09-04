class GetAllUsersResponseEntity {
  String? statusMsg;
  String? message;
  num? totalUsers;
  MetadataEntity? metadata;
  List<UserEntity>? users;

  GetAllUsersResponseEntity({
    this.totalUsers,
    this.metadata,
    this.users,
    this.message,
    this.statusMsg
  });
}

class MetadataEntity {
  num? currentPage;
  num? numberOfPages;
  num? limit;
  num? nextPage;

  MetadataEntity({
    this.currentPage,
    this.numberOfPages,
    this.limit,
    this.nextPage,
  });
}

class UserEntity {
  String? id;
  String? name;
  String? email;
  String? createdAt;

  UserEntity({
    this.id,
    this.name,
    this.email,
    this.createdAt,
  });
}