import 'package:e_commerce/e_commerce/core/resource/app_constants.dart';
import 'package:e_commerce/e_commerce/core/resource/color_app_ecommerce.dart';
import 'package:e_commerce/e_commerce/core/resource/images.dart';
import 'package:e_commerce/e_commerce/core/widget/bottom_check_out.dart';
import 'package:e_commerce/e_commerce/feature/cart/cubit/cart_state.dart';
import 'package:e_commerce/e_commerce/feature/cart/cubit/get_cart_view_model.dart';
import 'package:e_commerce/e_commerce/feature/cart/wiedget/cart_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartScreen extends StatefulWidget {
  static String routeName = "Cart Screen";
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      GetCartViewModel.get(context).getCart();
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocBuilder<GetCartViewModel,CartState>(
      builder: (context, state) {
        return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: Text(
                AppConstants.Cart,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              titleSpacing: size.width * 0.03,
              toolbarHeight: size.height * 0.13,
              actions: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.search,
                      size: size.width * 0.055,
                      color: ColorAppEcommerce.darkBlueColor,
                    ),
                  ),
                ),
              ],
              elevation: 0,
            ),
          body: state is successGetCartState
              ? Padding(
              padding: const EdgeInsets.all(8.0),
                child: Column(
                 children: [
                 Expanded(
                  child: ListView.builder(
                    itemCount:
                    state.getCartResponseEntity.data!.products!.length,
                    itemBuilder: (context, index) {
                      return CartItem(
                        state.getCartResponseEntity.data!.products![index],
                      );
                    },
                  ),
                ),
                 BottomCheckOut(
                  args: state.getCartResponseEntity.data!,
                  size: size,
                ),
              ],
            ),
          )
              : Center(
               child: CircularProgressIndicator(
              color: ColorAppEcommerce.darkBlueColor,
            ),
          ),
        );
      },
    );
  }
}