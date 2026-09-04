import 'package:e_commerce/e_commerce/domain/entities/product_response_entity.dart';

import 'category_response_entity.dart';

class GetCartResponseEntity {
String? status;
num? numOfCartItems;
String? cartId;
CartDataEntity? data;

GetCartResponseEntity({
  this.status,
  this.numOfCartItems,
  this.cartId,
  this.data,
});
}

class CartDataEntity {
  String? id;
  String? cartOwner;
  List<CartProductEntity>? products;

  num? v;
  num? totalCartPrice;

  CartDataEntity({
    this.id,
    this.cartOwner,
    this.products,
    this.v,
    this.totalCartPrice,
  });
}

class CartProductEntity {
  num? count;
  String? id;
  ProductEntity? product;
  num? price;

  CartProductEntity({
    this.count,
    this.id,
    this.product,
    this.price,
  });
}

class ProductEntity {
  List<SubCategoryEntity>? subcategory;
  String? id;
  String? title;
  num? quantity;
  String? imageCover;
  CategoryOrBrandsResponseEntity? category;
  CategoryOrBrandsResponseEntity? brand;
  num? ratingsAverage;

  ProductEntity({
    this.subcategory,
    this.id,
    this.title,
    this.quantity,
    this.imageCover,
    this.category,
    this.brand,
    this.ratingsAverage,
  });
}







