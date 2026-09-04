import '../../domain/entities/add_to_cart_response_entity.dart';

class AddToCartResponseDto extends AddToCartResponseEntity {
  AddToCartResponseDto({
    super.status,
    super.message,
    super.numOfCartItems,
    super.cartId,
    super.data,
    this.statusMsg,
  });
  String? statusMsg;

  factory AddToCartResponseDto.fromJson(Map<String, dynamic> json) {
    return AddToCartResponseDto(
      statusMsg: json['statusMsg'],
      status: json['status'],
      message: json['message'],
      numOfCartItems: json['numOfCartItems'],
      cartId: json['cartId'],
      data: json['data'] == null
          ? null
          : AddDataCartDto.fromJson(json['data']),
    );
  }

}

class AddDataCartDto extends AddDataCartEntity {
  AddDataCartDto({
    super.id,
    super.cartOwner,
    super.products,
    super.createdAt,
    super.updatedAt,
    super.v,
    super.totalCartPrice,
  });

  factory AddDataCartDto.fromJson(Map<String, dynamic> json) {
    return AddDataCartDto(
      id: json['_id'],
      cartOwner: json['cartOwner'],
      products: (json['products'] as List?)
          ?.map((e) => AddProductDto.fromJson(e))
          .toList(),
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
      totalCartPrice: json['totalCartPrice'],
    );
  }

}

class AddProductDto extends AddProductEntity {
  AddProductDto({
    super.count,
    super.id,
    super.product,
    super.price,
  });

  factory AddProductDto.fromJson(Map<String, dynamic> json) {
    return AddProductDto(
      count: json['count'],
      id: json['_id'],
      product: json['product'],
      price: json['price'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'count': count,
      '_id': id,
      'product': product,
      'price': price,
    };
  }
}