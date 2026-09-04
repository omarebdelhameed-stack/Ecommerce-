class CategoryOrBrandsResponseEntity {
  final int? results;
  final List<CategoryOrBrandsEntity>? data;

  CategoryOrBrandsResponseEntity({
    this.results,
    this.data,
  });
}


class CategoryOrBrandsEntity {
  final String? id;
  final String? name;
  final String? slug;
  final String? image;


  CategoryOrBrandsEntity({
    this.id,
    this.name,
    this.slug,
    this.image,

  });
}