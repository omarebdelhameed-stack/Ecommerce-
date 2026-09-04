import '../../domain/entities/get_all_users_response_entity.dart';

class GetAllUsersResponseDto extends GetAllUsersResponseEntity {
  GetAllUsersResponseDto({
    super.totalUsers,
    super.metadata,
    super.users,
    super.message,
    super.statusMsg
  });

  factory GetAllUsersResponseDto.fromJson(
      Map<String, dynamic> json,
      ) {
    return GetAllUsersResponseDto(
      totalUsers: json['totalUsers'],
      message: json['message'],
      statusMsg: json['statusMsg'],
      metadata: json['metadata'] == null
          ? null
          : MetadataDto.fromJson(json['metadata']),
      users: (json['users'] as List?)
          ?.map((e) => UserDto.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalUsers': totalUsers,
      'metadata': (metadata as MetadataDto?)?.toJson(),
      'users': users
          ?.map((e) => (e as UserDto).toJson())
          .toList(),
    };
  }
}

class MetadataDto extends MetadataEntity {
  MetadataDto({
    super.currentPage,
    super.numberOfPages,
    super.limit,
    super.nextPage,
  });

  factory MetadataDto.fromJson(Map<String, dynamic> json) {
    return MetadataDto(
      currentPage: json['currentPage'],
      numberOfPages: json['numberOfPages'],
      limit: json['limit'],
      nextPage: json['nextPage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currentPage': currentPage,
      'numberOfPages': numberOfPages,
      'limit': limit,
      'nextPage': nextPage,
    };
  }
}

class UserDto extends UserEntity {
  UserDto({
    super.id,
    super.name,
    super.email,
    super.createdAt,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['_id'],
      name: json['name'],
      email: json['email'],
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'createdAt': createdAt,
    };
  }
}