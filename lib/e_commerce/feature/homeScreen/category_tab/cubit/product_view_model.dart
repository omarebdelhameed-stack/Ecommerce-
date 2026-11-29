import 'package:bloc/bloc.dart';
import 'package:e_commerce/e_commerce/domain/entities/product_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/use_case/add_cart.dart';
import 'package:e_commerce/e_commerce/domain/use_case/add_wish_list.dart';
import 'package:e_commerce/e_commerce/domain/use_case/get_all_product.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/category_tab/cubit/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class ProductViewModel extends Cubit<ProductState>{
  GetAllProductUseCase getAllProduct;
  AddCart addCart;
  AddWishList addWishList;
  ProductViewModel(this.getAllProduct,this.addCart,this.addWishList):super(ProductInitialState());

  static ProductViewModel get(context) => BlocProvider.of(context);

  int numCartItem = 0 ;
  List<ProductEntity> product = [];

  void productAll()async{
    emit(ProductLoadingState());
    var either = await getAllProduct.invoke();
    either.fold(
        (failures) {
          emit(ProductErrorState(failures));
        },
        (response) {
          product = response.data!;
          emit(ProductSuccessState(response));
        },

    );
  }

  void addToCart(String productId)async{
    emit(AddToCartLoadingState());
    var either = await addCart.invoke(productId);
    either.fold(
          (failures) {
            print("AddToCart Error: ${failures.errorMessage}");
        emit(AddToCartErrorState(failures));
      },
          (response) {
            numCartItem = response.numOfCartItems!.toInt();
            print("numCartItem = $numCartItem");
        emit(AddToCartSuccessState(response));
      },

    );
  }

  void addToWish(String productId)async{
    emit(AddToWishLoadingState());
    var either = await addWishList.invoke(productId);
    either.fold(
          (failures) {
        emit(AddToWishErrorState(failures));
      },
          (response) {
            emit(AddToWishSuccessState(response));
            print("FavSuccess");
          }

    );
  }

}