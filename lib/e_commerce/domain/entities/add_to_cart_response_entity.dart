class AddToCartResponseEntity {
  String? status;
  String? message;
  num? numOfCartItems;
  String? cartId;
  AddDataCartEntity? data;

  AddToCartResponseEntity({
    this.status,
    this.message,
    this.numOfCartItems,
    this.cartId,
    this.data,
  });
}

class AddDataCartEntity {
  String? id;
  String? cartOwner;
  List<AddProductEntity>? products;
  String? createdAt;
  String? updatedAt;
  num? v;
  num? totalCartPrice;

  AddDataCartEntity({
    this.id,
    this.cartOwner,
    this.products,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.totalCartPrice,
  });
}

class AddProductEntity {
  num? count;
  String? id;
  String? product;
  num? price;

  AddProductEntity({
    this.count,
    this.id,
    this.product,
    this.price,
  });
}