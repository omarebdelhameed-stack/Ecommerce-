import 'package:e_commerce/e_commerce/core/widget/custom_or_product_widget.dart';
import 'package:e_commerce/e_commerce/di/di.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/category_tab/cubit/product_state.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/category_tab/cubit/product_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/resource/app_constants.dart';
import '../../../core/resource/color_app_ecommerce.dart';
import '../../../core/resource/images.dart';

class CategoryTab extends StatefulWidget {
  const CategoryTab({super.key});

  @override
  State<CategoryTab> createState() => _CategoryTabState();
}

class _CategoryTabState extends State<CategoryTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ProductViewModel.get(context).productAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    // 1. تعريف الكائن viewModel هنا
    final viewModel = ProductViewModel.get(context);

    return BlocBuilder<ProductViewModel, ProductState>(
      builder: (context, state) {
        final size = MediaQuery.of(context).size;

        if (state is ProductErrorState) {
          return Center(
            child: Text(state.failures.errorMessage),
          );
        }

        return viewModel.product.isNotEmpty
            ? Padding(
          padding: const EdgeInsets.all(8.0),
             child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 0.7,
            ),
              itemBuilder: (context, index) {
              return CustomProductWidget(viewModel.product[index]);
            },
            itemCount: viewModel.product.length,
          ),
        )
            : Center(
             child: CircularProgressIndicator(
            color: ColorAppEcommerce.darkBlueColor,
          ),
        );
      },
    );
  }
}