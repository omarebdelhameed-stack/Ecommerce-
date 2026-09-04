import 'package:e_commerce/e_commerce/core/resource/app_constants.dart';
import 'package:e_commerce/e_commerce/core/resource/color_app_ecommerce.dart';
import 'package:e_commerce/e_commerce/core/resource/images.dart';
import 'package:e_commerce/e_commerce/domain/entities/product_response_entity.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/category_tab/cubit/product_view_model.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/category_tab/product_details.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CustomProductWidget extends StatelessWidget {
  ProductEntity productEntity;

  CustomProductWidget(this.productEntity);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return InkWell(
      onTap: () => Navigator.pushNamed(context, ProductDetails.routeName,
          arguments: productEntity),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: ColorAppEcommerce.darkBlueColor,
            width: 2,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: productEntity.imageCover ?? "",
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Center(
                      child: CircularProgressIndicator(
                        color: ColorAppEcommerce.darkBlueColor,
                      ),
                    ),
                    errorWidget: (context, url, error) => Icon(Icons.error),
                  ),
                  Positioned(
                    top: size.height * 0.004,
                    right: size.width * 0.025,
                    child: Container(
                      decoration: BoxDecoration(
                        color: ColorAppEcommerce.whiteColor,
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(7),
                      child: InkWell(
                        onTap: () {
                          ProductViewModel.get(context)
                              .addToWish(productEntity.id ?? '');
                        },
                        child: Image.asset(
                          IconImages.favSelectedIcon,
                          height: size.width * 0.045,
                          width: size.width * 0.045,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      productEntity.title ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: ColorAppEcommerce.darkBlueColor,
                      ),
                    ),
                    SizedBox(height: size.height * 0.002),
                    Text(
                      productEntity.description ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: ColorAppEcommerce.darkBlueColor,
                      ),
                    ),
                    SizedBox(height: size.height * 0.004),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${productEntity.price ?? 0} ${AppConstants.EGP}",
                          style:
                          Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: ColorAppEcommerce.darkBlueColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: size.height * 0.006),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            "${AppConstants.review}(${productEntity.ratingsAverage})",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                              color: ColorAppEcommerce.darkBlueColor,
                            ),
                          ),
                        ),
                        Container(
                          height: size.height * 0.036,
                          width: size.width * 0.08,
                          margin: EdgeInsets.only(left: size.width * 0.02),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: ColorAppEcommerce.darkBlueColor,
                          ),
                          child: Center(
                            child: InkWell(
                              onTap: () {
                                ProductViewModel.get(context).addToCart(productEntity.id??'');
                              },
                              customBorder: const CircleBorder(),
                              child: Icon(
                                Icons.add,
                                color: ColorAppEcommerce.whiteColor,
                                size: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}