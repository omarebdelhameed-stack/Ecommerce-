import 'package:bloc/bloc.dart';
import 'package:e_commerce/e_commerce/domain/use_case/del_cart_use_case.dart';
import 'package:e_commerce/e_commerce/domain/use_case/get_cart_use_case.dart';
import 'package:e_commerce/e_commerce/domain/use_case/update_cart_use_case.dart';
import 'package:e_commerce/e_commerce/feature/cart/cubit/cart_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/get_cart_response_entity.dart';

class GetCartViewModel extends Cubit<CartState> {
  GetCartUseCase getCartUseCase;
  DelCartUseCase delCartUseCase;
  UpdateCartUseCase updateCartUseCase;

  GetCartViewModel(this.getCartUseCase, this.delCartUseCase, this.updateCartUseCase)
      : super(InitialGetCartState());

  static GetCartViewModel get(context) => BlocProvider.of(context);

  List<CartProductEntity> cart = [];
  GetCartResponseEntity? cartResponseEntity;

  void getCart() async {
    emit(loadingGetCartState());
    var either = await getCartUseCase.invoke();
    either.fold(
          (failures) {
        emit(errorGetCartState(failures));
      },
          (response) {
        cartResponseEntity = response;
        cart = response.data!.products ?? [];
        emit(successGetCartState(response));
      },
    );
  }

  void updateCart(String product, int count) async {
    final previousCart = List<CartProductEntity>.from(cart);

    final index = cart.indexWhere((element) => element.product?.id == product);
    if (index != -1) {
      cart[index].count = count;
      if (cartResponseEntity != null) {
        emit(successGetCartState(cartResponseEntity!));
      }
    }

    var either = await updateCartUseCase.invoke(product, count);
    either.fold(
          (failures) {
        cart = previousCart;
        emit(errorUpdateState(failures));
        if (cartResponseEntity != null) {
          emit(successGetCartState(cartResponseEntity!));
        }
      },
          (response) {
        cartResponseEntity = response;
        cart = response.data!.products ?? [];
        emit(successGetCartState(response));
      },
    );
  }

  void delCart(String product) async {
    final previousCart = List<CartProductEntity>.from(cart);

    cart.removeWhere((element) => element.product?.id == product);
    if (cartResponseEntity != null) {
      emit(successGetCartState(cartResponseEntity!));
    }

    var either = await delCartUseCase.invoke(product);
    either.fold(
          (failures) {
        cart = previousCart;
        emit(errorDelCartState(failures));
        if (cartResponseEntity != null) {
          emit(successGetCartState(cartResponseEntity!));
        }
      },
          (response) {
        cartResponseEntity = response;
        cart = response.data!.products ?? [];
        emit(successGetCartState(response));
      },
    );
  }
}