import '../../domain/entities/add_to_wishlist_response_entity.dart';

import '../../domain/entities/add_to_wishlist_response_entity.dart';

class AddToWishlistResponseDto extends AddToWishlistResponseEntity {
  AddToWishlistResponseDto({
    super.status,
    super.message,
    super.data,
  });

  factory AddToWishlistResponseDto.fromJson(
      Map<String, dynamic> json,
      ) {
    return AddToWishlistResponseDto(
      status: json['status'],
      message: json['message'],
      data: (json['data'] as List?)
          ?.map((e) => e.toString())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data,
    };
  }
}

