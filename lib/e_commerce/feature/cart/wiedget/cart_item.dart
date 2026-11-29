import 'package:e_commerce/e_commerce/core/resource/app_constants.dart';
import 'package:e_commerce/e_commerce/core/widget/plas_and_mince_button.dart';
import 'package:e_commerce/e_commerce/domain/entities/get_cart_response_entity.dart';
import 'package:e_commerce/e_commerce/feature/cart/cubit/get_cart_view_model.dart';
import 'package:flutter/material.dart';

import '../../../core/resource/color_app_ecommerce.dart';

class CartItem extends StatelessWidget {
  final CartProductEntity cartProductEntity;

  const CartItem(this.cartProductEntity, {super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: size.width * 0.03,
        vertical: size.height * 0.01,
      ),
      padding: EdgeInsets.all(size.width * 0.025),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size.width * 0.04),
        border: Border.all(
          color: ColorAppEcommerce.darkBlueColor,
          width: 2,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: size.width * 0.25,
            height: size.width * 0.25,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(size.width * 0.03),
              child: Image.network(
                cartProductEntity.product?.imageCover ?? "",
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                const Icon(Icons.image_not_supported),
              ),
            ),
          ),

          SizedBox(width: size.width * 0.03),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                          cartProductEntity.product?.title ?? "",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleLarge
                      ),
                    ),
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: () {
                        GetCartViewModel.get(context).delCart(cartProductEntity.product?.id ??"",);
                      },
                      icon: Icon(
                        Icons.delete,
                        size: size.width * 0.06,
                        color: ColorAppEcommerce.darkBlueColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: size.height * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                        "${AppConstants.EGP} ${cartProductEntity.price}",
                        style: Theme.of(context).textTheme.titleLarge
                    ),
                    PlusAndMinceButton(cartProductEntity: cartProductEntity),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}