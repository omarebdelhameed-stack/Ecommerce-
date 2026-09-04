
import 'package:e_commerce/e_commerce/domain/entities/category_response_entity.dart';

class ProductResponseEntity {
  num? results;
  ProductMetadataEntity? metadata;
  List<ProductEntity>? data;

  ProductResponseEntity({
    this.results,
    this.metadata,
    this.data,
  });
}

class ProductMetadataEntity {
  num? currentPage;
  num? numberOfPages;
  num? limit;
  num? nextPage;

  ProductMetadataEntity({
    this.currentPage,
    this.numberOfPages,
    this.limit,
    this.nextPage,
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
  num? priceAfterDiscount;
  String? imageCover;
  CategoryOrBrandsResponseEntity? category;
  CategoryOrBrandsResponseEntity? brand;
  num? ratingsAverage;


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
    this.priceAfterDiscount,
    this.imageCover,
    this.category,
    this.brand,
    this.ratingsAverage,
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

