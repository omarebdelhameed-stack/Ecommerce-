import '../../domain/entities/get_wishlist_response_entity.dart';

class GetWishlistResponseDto extends GetWishlistResponseEntity {
  GetWishlistResponseDto({
    super.status,
    super.count,
    super.data,
    super.message,
  });

  factory GetWishlistResponseDto.fromJson(Map<String, dynamic> json) {
    return GetWishlistResponseDto(
      status: json['status'],
      message: json['message'],
      count: json['count'],
      data: (json['data'] as List?)
          ?.map((e) => ProductDto.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'count': count,
      'data': data
          ?.map((e) => (e as ProductDto).toJson())
          .toList(),
    };
  }
}

class ProductDto extends ProductEntity {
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
    super.imageCover,
    super.category,
    super.brand,
    super.ratingsAverage,
    super.createdAt,
    super.updatedAt,
    super.v,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) {
    return ProductDto(
      sold: json['sold'],

      images: (json['images'] as List?)
          ?.map((e) => e.toString())
          .toList(),

      subcategory: (json['subcategory'] as List?)
          ?.map((e) => SubCategoryDto.fromJson(e))
          .toList(),

      ratingsQuantity: json['ratingsQuantity'],

      id: json['_id'] ?? json['id'],

      title: json['title'],

      slug: json['slug'],

      description: json['description'],

      quantity: json['quantity'],

      price: json['price'],

      imageCover: json['imageCover'],

      category: json['category'] == null
          ? null
          : CategoryDto.fromJson(json['category']),

      brand: json['brand'] == null
          ? null
          : BrandDto.fromJson(json['brand']),

      ratingsAverage: json['ratingsAverage'],

      createdAt: json['createdAt'],

      updatedAt: json['updatedAt'],

      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sold': sold,

      'images': images,

      'subcategory': subcategory
          ?.map((e) => (e as SubCategoryDto).toJson())
          .toList(),

      'ratingsQuantity': ratingsQuantity,

      '_id': id,

      'title': title,

      'slug': slug,

      'description': description,

      'quantity': quantity,

      'price': price,

      'imageCover': imageCover,

      'category': (category as CategoryDto?)?.toJson(),

      'brand': (brand as BrandDto?)?.toJson(),

      'ratingsAverage': ratingsAverage,

      'createdAt': createdAt,

      'updatedAt': updatedAt,

      '__v': v,
    };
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
      id: json['_id'] ?? json['id'],
      name: json['name'],
      slug: json['slug'],
      category: json['category'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'slug': slug,
      'category': category,
    };
  }
}

class CategoryDto extends CategoryEntity {
  CategoryDto({
    super.id,
    super.name,
    super.slug,
    super.image,
  });

  factory CategoryDto.fromJson(Map<String, dynamic> json) {
    return CategoryDto(
      id: json['_id'] ?? json['id'],
      name: json['name'],
      slug: json['slug'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'slug': slug,
      'image': image,
    };
  }
}

class BrandDto extends BrandEntity {
  BrandDto({
    super.id,
    super.name,
    super.slug,
    super.image,
  });

  factory BrandDto.fromJson(Map<String, dynamic> json) {
    return BrandDto(
      id: json['_id'] ?? json['id'],
      name: json['name'],
      slug: json['slug'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'slug': slug,
      'image': image,
    };
  }
}