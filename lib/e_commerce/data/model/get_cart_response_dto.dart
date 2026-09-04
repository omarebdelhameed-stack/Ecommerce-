import 'package:e_commerce/e_commerce/data/model/category_respons_dto.dart';
import 'package:e_commerce/e_commerce/domain/entities/category_response_entity.dart';

import '../../domain/entities/get_cart_response_entity.dart';
import '../../domain/entities/product_response_entity.dart' hide ProductEntity;

class GetCartResponseDto extends GetCartResponseEntity {
  GetCartResponseDto({
    super.status,
    super.numOfCartItems,
    super.cartId,
    super.data,
    this.message,
    this.statusMsg,
  });
  String? statusMsg ;
  String? message ;

  factory GetCartResponseDto.fromJson(Map<String, dynamic> json) {
    return GetCartResponseDto(
      status: json['status'],
      statusMsg: json['statusMsg'],
      message: json['message'],

      numOfCartItems: json['numOfCartItems'],
      cartId: json['cartId'],
      data: json['data'] == null
          ? null
          : CartDataDto.fromJson(json['data']),
    );
  }


}

class CartDataDto extends CartDataEntity {
  CartDataDto({
    super.id,
    super.cartOwner,
    super.products,
    this.createdAt,
    this.updatedAt,
    super.v,
    super.totalCartPrice,
  });
  String? createdAt;
  String? updatedAt;
  factory CartDataDto.fromJson(Map<String, dynamic> json) {
    return CartDataDto(
      id: json['_id'],
      cartOwner: json['cartOwner'],
      products: (json['products'] as List?)
          ?.map((e) => CartProductDto.fromJson(e))
          .toList(),
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
      totalCartPrice: json['totalCartPrice'],
    );
  }


}

class CartProductDto extends CartProductEntity {
  CartProductDto({
    super.count,
    super.id,
    super.product,
    super.price,
  });

  factory CartProductDto.fromJson(Map<String, dynamic> json) {
    return CartProductDto(
      count: json['count'],
      id: json['_id'],
      product: json['product'] == null
          ? null
          : ProductDto.fromJson(json['product']),
      price: json['price'],
    );
  }


}

class ProductDto extends ProductEntity {
  ProductDto({
    super.subcategory,
    super.id,
    super.title,
    super.quantity,
    super.imageCover,
    super.category,
    super.brand,
    super.ratingsAverage,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) {
    return ProductDto(
      subcategory: (json['subcategory'] as List?)
          ?.map((e) => SubCategoryDto.fromJson(e))
          .toList(),
      id: json['_id'] ?? json['id'],
      title: json['title'],
      quantity: json['quantity'],
      imageCover: json['imageCover'],
      category: json['category'] == null
          ? null
          : CategoryOrBrandsResponseDto.fromJson(json['category']),
      brand: json['brand'] == null
          ? null
          : CategoryOrBrandsResponseDto.fromJson(json['brand']),
      ratingsAverage: json['ratingsAverage'],
    );
  }

}

class SubCategoryDto extends SubCategoryEntity {
  SubCategoryDto({
    super.id,
    super.name,
    super.slug,
    super.category,
  });

  factory SubCategoryDto.fromJson(Map<String, dynamic> json) {
    return SubCategoryDto(
      id: json['_id'],
      name: json['name'],
      slug: json['slug'],
      category: json['category'],
    );
  }


}
