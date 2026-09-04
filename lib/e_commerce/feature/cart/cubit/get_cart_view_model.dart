import 'package:bloc/bloc.dart';
import 'package:e_commerce/e_commerce/domain/use_case/del_cart_use_case.dart';
import 'package:e_commerce/e_commerce/domain/use_case/get_cart_use_case.dart';
import 'package:e_commerce/e_commerce/domain/use_case/update_cart_use_case.dart';
import 'package:e_commerce/e_commerce/feature/cart/cubit/cart_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/get_cart_response_entity.dart';

class GetCartViewModel extends Cubit<CartState>{
  GetCartUseCase getCartUseCase;
  DelCartUseCase delCartUseCase ;
  UpdateCartUseCase updateCartUseCase;
  GetCartViewModel(this.getCartUseCase, this.delCartUseCase,this.updateCartUseCase): super(InitialGetCartState());
  static GetCartViewModel get(context) => BlocProvider.of(context);
  List<CartProductEntity> cart = [] ;
  void getCart()async{
    emit(loadingGetCartState());
    var either = await getCartUseCase.invoke();
    either.fold(
          (failures) {
        emit(errorGetCartState(failures));
      },
          (response) {
        cart = response.data!.products??[];
        emit(successGetCartState(response));
      },

    );
  }
  void delCart(String product)async{
    emit(loadingDelCartState());
    var either = await delCartUseCase.invoke( product);
    either.fold(
          (failures) {
        emit(errorDelCartState(failures));
      },
          (response) {
        cart = response.data!.products??[];
        emit(successGetCartState(response));
      },

    );
  }
  void updateCart(String product,int count)async{
    emit(loadingUpdateCartState());
    var either = await updateCartUseCase.invoke( product ,count);
    either.fold(
          (failures) {
        emit(errorUpdateState(failures));
      },
          (response) {
        cart = response.data!.products??[];
        emit(successGetCartState(response));
      },

    );
  }


}