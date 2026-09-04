import 'package:e_commerce/e_commerce/core/resource/app_constants.dart';
import 'package:e_commerce/e_commerce/core/resource/images.dart';
import 'package:e_commerce/e_commerce/core/widget/bottom_price_bar.dart';
import 'package:e_commerce/e_commerce/core/widget/description_read_more.dart';
import 'package:e_commerce/e_commerce/domain/entities/product_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';

import '../../../core/resource/color_app_ecommerce.dart';
import '../../../core/widget/plas_and_mince_button.dart';
import '../../../domain/entities/get_cart_response_entity.dart' hide ProductEntity;

class ProductDetails extends StatelessWidget {
  static const String routeName = "product details";

  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final args = ModalRoute.of(context)!.settings.arguments as ProductEntity;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        iconTheme: IconThemeData(color: ColorAppEcommerce.darkBlueColor),
        title: Text(
          args.title ?? "",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: ColorAppEcommerce.darkBlueColor,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ImageSlideshow(
                children:
                args.images?.map((url) => Image.network(url)).toList() ??
                    [],
                width: double.infinity,
                height: size.height * 0.4,
              ),
              SizedBox(height: size.height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      args.title ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: ColorAppEcommerce.darkBlueColor,
                      ),
                    ),
                  ),
                  Text(
                    "${args.price ?? 0} ${AppConstants.EGP}",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: ColorAppEcommerce.darkBlueColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.025),
              Row(
                children: [
                  Text(
                    "${args.sold} ${AppConstants.sold}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: ColorAppEcommerce.darkBlueColor,
                    ),
                  ),
                  SizedBox(width: size.width * 0.02),
                  Text(
                    "(${args.ratingsAverage})",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: ColorAppEcommerce.darkBlueColor,
                    ),
                  ),
                  const Spacer(),
                  PlusAndMinceButton(),
                ],
              ),
              SizedBox(height: size.height * 0.03),
              Text(
                AppConstants.description,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: ColorAppEcommerce.darkBlueColor,
                ),
              ),
              SizedBox(height: size.height * 0.02),
              DescriptionReadMore(args.description ?? ""),

              SizedBox(height: size.height * 0.02),
              BottomPriceBar(args: args, size: size),
              SizedBox(height: size.height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}