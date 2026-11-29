import 'package:bloc/bloc.dart';
import 'package:e_commerce/e_commerce/domain/use_case/del_fav.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/fav_tab/cubit/fav_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/entities/get_wishlist_response_entity.dart';
import '../../../../domain/entities/remove_wishlist_response_entity.dart';
import '../../../../domain/use_case/get_wish.dart';

class GetWishViewModel extends Cubit<WishState> {
  GetWish getWish;
  DelFav delFav;
  RemoveFromWishlistResponseEntity? removeFromWishlistResponseEntity;

  static GetWishViewModel get(context) => BlocProvider.of(context);
  List<ProductEntity> wish = [];
  List<String> data = [];
  GetWishlistResponseEntity? getWishlistResponseEntity;

  GetWishViewModel(this.getWish, this.delFav) : super(InitialWishState());

  void getWishList() async {
    emit(loadingGetWishState());
    var either = await getWish.invoke();
    either.fold(
          (failures) {
        emit(errorGetWishState(failures));
      },
          (response) {
        getWishlistResponseEntity = response;
        wish = response.data ?? [];
        emit(successGetWishState(response));
      },
    );
  }

  void delWish(String product) async {
    final previousWish = List<ProductEntity>.from(wish);

    wish.removeWhere((element) => element.id == product);

    if (getWishlistResponseEntity != null) {
      getWishlistResponseEntity!.data = wish;
      emit(successGetWishState(getWishlistResponseEntity!));
    }

    var either = await delFav.invoke(product);

    either.fold(
          (failures) {
        wish = previousWish;
        emit(errorDelWishState(failures));
        if (getWishlistResponseEntity != null) {
          getWishlistResponseEntity!.data = wish;
          emit(successGetWishState(getWishlistResponseEntity!));

        }

      },
          (response) {
        data = response.data ?? [];
        emit(successDelWishState(response));
      },
    );
  }
}