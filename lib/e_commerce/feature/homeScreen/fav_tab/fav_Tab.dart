import 'package:e_commerce/e_commerce/feature/homeScreen/fav_tab/cubit/fav_state.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/fav_tab/fav_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/fav_tab/cubit/fav_view_model.dart';
import '../../../core/resource/color_app_ecommerce.dart';

class FavTab extends StatefulWidget {
  const FavTab({Key? key}) : super(key: key);

  @override
  State<FavTab> createState() => _FavTabState();
}

class _FavTabState extends State<FavTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      GetWishViewModel.get(context).getWishList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GetWishViewModel, WishState>(
      listener: (context, state) {
        if (state is errorDelWishState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.failures.errorMessage)),
          );
        }
      },
      builder: (context, state){
      var viewModel = GetWishViewModel.get(context);
     return state is successGetWishState || state is successDelWishState?
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
            ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: viewModel.wish.length,
                itemBuilder: (context, index) {
                  return WishItem(
                    viewModel.wish[index]
                  );
                },
              ),
          ]
            ),
      ),

      )

        :
       Center(
         child: CircularProgressIndicator(
         color: ColorAppEcommerce.darkBlueColor,
         ),
        );
      },

    );
  }
}