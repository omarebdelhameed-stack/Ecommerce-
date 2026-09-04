

import 'package:e_commerce/e_commerce/domain/use_case/add_wish_list.dart';
import 'package:e_commerce/e_commerce/domain/use_case/del_cart_use_case.dart';
import 'package:e_commerce/e_commerce/domain/use_case/get_all_product.dart';
import 'package:e_commerce/e_commerce/domain/use_case/update_cart_use_case.dart';

import '../data/data_source/remote_data/auth_remote_dta_source_impl.dart';
import '../data/data_source/remote_data/cart_data_source_impl.dart';
import '../data/data_source/remote_data/home_remote_data_source_impl.dart';
import '../data/repository/auth_repository_impl.dart';
import '../data/repository/cart_repository_impl.dart';
import '../data/repository/home_repository_impl.dart';
import '../domain/use_case/add_cart.dart';
import '../domain/use_case/del_fav.dart';
import '../domain/use_case/get_all_users.dart';
import '../domain/use_case/get_cart_use_case.dart';
import '../domain/use_case/get_wish.dart';
import '../domain/use_case/update_password_use_case.dart';
import '../domain/use_case/update_user_data_use_case.dart';

GetAllProductUseCase productViewModel (){
  return GetAllProductUseCase(
      HomeRepositoryImpl(
          homeRemoteDataSource: HomeRemoteDataSourceImpl()
      ));
}

AddCart addCartViewModel (){
  return AddCart(
      homeRepository: HomeRepositoryImpl(
      homeRemoteDataSource: HomeRemoteDataSourceImpl()));
}

GetCartUseCase getCart(){
  return GetCartUseCase(
      CartRepositoryImpl(CartDataSourceImpl()));
}

DelCartUseCase delCart(){
  return DelCartUseCase(CartRepositoryImpl(CartDataSourceImpl()));
}

UpdateCartUseCase updateCart(){
  return UpdateCartUseCase(CartRepositoryImpl(CartDataSourceImpl()));
}

AddWishList addWishList(){
  return AddWishList(
      homeRepository: HomeRepositoryImpl(
          homeRemoteDataSource: HomeRemoteDataSourceImpl()));
}

GetWish getWish(){
  return GetWish(
      CartRepositoryImpl(CartDataSourceImpl()));
}

DelFav delFav(){
  return DelFav(
      CartRepositoryImpl(CartDataSourceImpl()));
}
GetAllUsers getAllUsers() {
  return GetAllUsers(CartRepositoryImpl(CartDataSourceImpl()));
}
UpdateUserDataUseCase updateUser() {
 return UpdateUserDataUseCase(
      AuthRepositoryImpl(authRemoteDataSource: AuthRemoteDataSourceImpl()));
}
UpdatePasswordUseCase updatePasswordUseCase() {
  return UpdatePasswordUseCase(CartRepositoryImpl(CartDataSourceImpl()));
}