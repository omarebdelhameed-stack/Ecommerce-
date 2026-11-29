import 'package:e_commerce/e_commerce/feature/cart/cubit/get_cart_view_model.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/get_cart_response_entity.dart';
import '../resource/color_app_ecommerce.dart';
import '../resource/images.dart';

class PlusAndMinceButton extends StatelessWidget {
  final CartProductEntity? cartProductEntity;

  const PlusAndMinceButton({this.cartProductEntity, super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final count = cartProductEntity?.count ?? 0;

    return Container(
      height: size.height * 0.045,
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.025),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: ColorAppEcommerce.darkBlueColor,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: () {
              if (cartProductEntity == null) return;
              final newCount = count.toInt() - 1;
              GetCartViewModel.get(context).updateCart(
                cartProductEntity?.product?.id ?? "",
                newCount,
              );

            },
            child: Image.asset(
              IconImages.minceIcon,
              height: size.height * 0.018,
            ),
          ),
          SizedBox(width: size.width * 0.03),
          Text(
            "$count",
            style: TextStyle(color: ColorAppEcommerce.whiteColor),
          ),
          SizedBox(width: size.width * 0.03),
          InkWell(
            onTap: () {
              if (cartProductEntity == null) return;
              final newCount = count.toInt() + 1;
              GetCartViewModel.get(context).updateCart(
                cartProductEntity?.product?.id ?? "",
                newCount,
              );

            },
            child: Image.asset(
              IconImages.plusIcon,
              height: size.height * 0.018,
            ),
          ),
        ],
      ),
    );
  }
}