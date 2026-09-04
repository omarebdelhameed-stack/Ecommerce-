  import 'package:e_commerce/e_commerce/domain/entities/category_response_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
  import 'package:cached_network_image/cached_network_image.dart';

  class CustomOrBrandsCategoryWidget extends StatelessWidget {
    CategoryOrBrandsEntity categoryEntity;
     CustomOrBrandsCategoryWidget(this.categoryEntity);

    @override
    Widget build(BuildContext context) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: ClipOval(
              child: CachedNetworkImage(  // ← هنا استخدمت الباكدج
                imageUrl: categoryEntity.image??"",
                fit: BoxFit.cover,
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
          ),
          SizedBox(height: 6),
          Text(
            categoryEntity.name??"",
            style: Theme.of(context).textTheme.bodySmall,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 6),
        ],
      );
    }
  }