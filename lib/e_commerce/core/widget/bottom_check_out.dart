import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/get_cart_response_entity.dart';
import '../../domain/entities/product_response_entity.dart';
import '../resource/app_constants.dart';
import '../resource/color_app_ecommerce.dart';
import '../resource/images.dart';

class BottomCheckOut extends StatelessWidget {
  final CartDataEntity args;
  final Size size;

  BottomCheckOut({required this.args, required this.size});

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
                    "${AppConstants.EGP} ${args.totalCartPrice ?? 0}",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: ColorAppEcommerce.darkBlueColor,
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  // TODO: add to cart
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
                    SizedBox(width: size.width * 0.025),
                    Text(
                      AppConstants.checkOut,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: ColorAppEcommerce.whiteColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: size.width * 0.025),
                    Icon(Icons.arrow_forward,
                    color: ColorAppEcommerce.whiteColor,),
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
