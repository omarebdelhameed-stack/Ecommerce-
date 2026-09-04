class GetWishlistResponseEntity {
  String? status;
  num? count;
  List<ProductEntity>? data;
  String? message;

  GetWishlistResponseEntity({
    this.status,
    this.count,
    this.data,
    this.message,
  });
}

class ProductEntity {
  num? sold;
  List<String>? images;
  List<SubCategoryEntity>? subcategory;
  num? ratingsQuantity;
  String? id;
  String? title;
  String? slug;
  String? description;
  num? quantity;
  num? price;
  String? imageCover;
  CategoryEntity? category;
  BrandEntity? brand;
  num? ratingsAverage;
  String? createdAt;
  String? updatedAt;
  num? v;

  ProductEntity({
    this.sold,
    this.images,
    this.subcategory,
    this.ratingsQuantity,
    this.id,
    this.title,
    this.slug,
    this.description,
    this.quantity,
    this.price,
    this.imageCover,
    this.category,
    this.brand,
    this.ratingsAverage,
    this.createdAt,
    this.updatedAt,
    this.v,
  });
}

class SubCategoryEntity {
  String? id;
  String? name;
  String? slug;
  String? category;

  SubCategoryEntity({
    this.id,
    this.name,
    this.slug,
    this.category,
  });
}

class CategoryEntity {
  String? id;
  String? name;
  String? slug;
  String? image;

  CategoryEntity({
    this.id,
    this.name,
    this.slug,
    this.image,
  });
}

class BrandEntity {
  String? id;
  String? name;
  String? slug;
  String? image;

  BrandEntity({
    this.id,
    this.name,
    this.slug,
    this.image,
  });
}