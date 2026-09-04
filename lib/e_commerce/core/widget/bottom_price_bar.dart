import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/product_response_entity.dart';
import '../../feature/homeScreen/category_tab/cubit/product_view_model.dart';
import '../resource/app_constants.dart';
import '../resource/color_app_ecommerce.dart';
import '../resource/images.dart';

class BottomPriceBar extends StatelessWidget {
  final ProductEntity args;
  final Size size;

   BottomPriceBar({required this.args, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
         boxShadow: [
          BoxShadow(
            color: ColorAppEcommerce.blackColor.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.04,
            vertical: size.height * 0.012,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppConstants.totalPrice,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: ColorAppEcommerce.greyColor,
                    ),
                  ),
                  SizedBox(height: size.height * 0.002),
                  Text(
                    "${AppConstants.EGP} ${args.price ?? 0}",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: ColorAppEcommerce.darkBlueColor,
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  // TODO: add to cart
                  ProductViewModel.get(context).addToCart(args.id??'');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorAppEcommerce.darkBlueColor,
                  disabledBackgroundColor: ColorAppEcommerce.darkBlueColor,
                  elevation: 0,
                  padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.06,
                    vertical: size.height * 0.016,
                  ),
                  shape: const StadiumBorder(),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(IconImages.addToCartIcon, height: 20),
                    SizedBox(width: size.width * 0.025),
                    Text(
                      AppConstants.addCart,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: ColorAppEcommerce.whiteColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}





























