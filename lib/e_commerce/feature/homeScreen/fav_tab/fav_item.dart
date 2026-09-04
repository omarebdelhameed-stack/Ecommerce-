import 'package:e_commerce/e_commerce/core/resource/app_constants.dart';
import 'package:e_commerce/e_commerce/core/widget/elevated_button_app.dart';
import 'package:e_commerce/e_commerce/feature/cart/cubit/get_cart_view_model.dart';
import 'package:flutter/material.dart';
import '../../../core/resource/images.dart';
import '../../../domain/entities/get_wishlist_response_entity.dart';
import '../../../core/resource/color_app_ecommerce.dart';
import '../category_tab/cubit/product_view_model.dart';
import 'cubit/fav_view_model.dart';

class WishItem extends StatelessWidget {
  ProductEntity productEntity;
 WishItem (this.productEntity );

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
                productEntity.imageCover ?? "",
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
                          productEntity.title ?? "",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleLarge
                      ),
                    ),
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: () {
                        GetWishViewModel.get(context).delWish(productEntity.id??"");
                      },
                      icon:Image.asset(
                        IconImages.unFavIcon,
                        //height: size.height * 0.038
                      ),

                      ),
                  ],
                ),
                SizedBox(height: size.height * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                        "${AppConstants.EGP} ${productEntity.price}",
                        style: Theme.of(context).textTheme.titleLarge
                    ),
                    ElevatedButtonApp(
                        function: (){
                          ProductViewModel.get(context).addToCart(productEntity.id??'');
                        },
                        buttonName: AppConstants.addCart,
                        color: ColorAppEcommerce.darkBlueColor,
                        colorText:ColorAppEcommerce.whiteColor
                    )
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