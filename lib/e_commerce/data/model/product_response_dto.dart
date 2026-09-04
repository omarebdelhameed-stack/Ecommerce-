import 'package:e_commerce/e_commerce/data/model/category_respons_dto.dart';

import '../../domain/entities/product_response_entity.dart';

class ProductResponseDto extends ProductResponseEntity {
  ProductResponseDto({
    super.results,
    super.metadata,
    super.data,
    this.message,
    this.statusMsg,
  });
  String? message;
  String? statusMsg;


  factory ProductResponseDto.fromJson(Map<String, dynamic> json) {
    return ProductResponseDto(
      results: json['results'],
      metadata: json['metadata'] == null
          ? null
          : ProductMetadataDto.fromJson(json['metadata']),
      data: (json['data'] as List?)
          ?.map((e) => ProductDto.fromJson(e))
          .toList(),
    );
  }

}

class ProductMetadataDto extends ProductMetadataEntity {
  ProductMetadataDto({
    super.currentPage,
    super.numberOfPages,
    super.limit,
    super.nextPage,
  });

  factory ProductMetadataDto.fromJson(Map<String, dynamic> json) {
    return ProductMetadataDto(
      currentPage: json['currentPage'],
      numberOfPages: json['numberOfPages'],
      limit: json['limit'],
      nextPage: json['nextPage'],
    );
  }

}

class ProductDto extends ProductEntity {
  String? createdAt;
  String? updatedAt;
  ProductDto({
    super.sold,
    super.images,
    super.subcategory,
    super.ratingsQuantity,
    super.id,
    super.title,
    super.slug,
    super.description,
    super.quantity,
    super.price,
    super.priceAfterDiscount,
    super.imageCover,
    super.category,
    super.brand,
    super.ratingsAverage,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) {
    return ProductDto(
      sold: json['sold'],
      images: (json['images'] as List?)?.map((e) => e.toString()).toList(),
      subcategory: (json['subcategory'] as List?)
          ?.map((e) => SubCategoryDto.fromJson(e))
          .toList(),
      ratingsQuantity: json['ratingsQuantity'],
      id: json['_id'],
      title: json['title'],
      slug: json['slug'],
      description: json['description'],
      quantity: json['quantity'],
      price: json['price'],
      priceAfterDiscount: json['priceAfterDiscount'],
      imageCover: json['imageCover'],
      category: json['category'] == null
          ? null
          : CategoryOrBrandsResponseDto.fromJson(json['category']),
      brand: json['brand'] == null
          ? null
          : CategoryOrBrandsResponseDto.fromJson(json['brand']),
      ratingsAverage: json['ratingsAverage'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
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


