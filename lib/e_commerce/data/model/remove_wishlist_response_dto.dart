
import '../../domain/entities/remove_wishlist_response_entity.dart';

class RemoveFromWishlistResponseDto extends RemoveFromWishlistResponseEntity {
  RemoveFromWishlistResponseDto({
    super.status,
    super.message,
    super.data,
  });

  factory RemoveFromWishlistResponseDto.fromJson(
      Map<String, dynamic> json,
      ) {
    return RemoveFromWishlistResponseDto(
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