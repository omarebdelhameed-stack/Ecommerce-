import 'package:e_commerce/e_commerce/domain/entities/category_response_entity.dart';

class CategoryOrBrandsResponseDto extends CategoryOrBrandsResponseEntity {
  CategoryOrBrandsResponseDto({
    super.results,
    this.metadata,
    super.data,
    this.message,
    this.statusMsg
  });

  factory CategoryOrBrandsResponseDto.fromJson(Map<String, dynamic> json) {
    return CategoryOrBrandsResponseDto(
      results: json['results'],
      statusMsg: json['statusMsg'],
      message: json['message'],
      metadata: json['metadata'] != null
          ? MetadataDto.fromJson(json['metadata'])
          : null,
      data: json['data'] != null
          ? List<CategoryOrBrandsDto>.from(
        json['data'].map((x) => CategoryOrBrandsDto.fromJson(x)),
      )
          : null,
    );
  }

  MetadataDto? metadata;
  String? statusMsg;
  String? message;

}

class MetadataDto {
  int? currentPage;
  int? numberOfPages;
  int? limit;

  MetadataDto({
    this.currentPage,
    this.numberOfPages,
    this.limit,
  });

  factory MetadataDto.fromJson(Map<String, dynamic> json) {
    return MetadataDto(
      currentPage: json['currentPage'],
      numberOfPages: json['numberOfPages'],
      limit: json['limit'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currentPage': currentPage,
      'numberOfPages': numberOfPages,
      'limit': limit,
    };
  }
}

class CategoryOrBrandsDto extends CategoryOrBrandsEntity {

  String? createdAt;
  String? updatedAt;

  CategoryOrBrandsDto({
    super.id,
    super.name,
    super.slug,
    super.image,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryOrBrandsDto.fromJson(Map<String, dynamic> json) {
    return CategoryOrBrandsDto(
      id: json['_id'],
      name: json['name'],
      slug: json['slug'],
      image: json['image'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

}