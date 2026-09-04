import 'package:e_commerce/e_commerce/domain/entities/get_all_users_response_entity.dart';
import 'package:e_commerce/e_commerce/domain/entities/update_password_response_entity.dart';

import '../../../../domain/entities/update_user_response_entity.dart';
import '../../../../domain/failures.dart';

abstract class UserUpdateState {
  get failures => null;
}

class UserUpdateInitialStateState extends UserUpdateState {}

class UserUpdateLoadingState extends UserUpdateState {}


class UserUpdateSuccessState extends UserUpdateState {
  UpdateUserDataResponseEntity updateUserDataResponseEntity;
  UserUpdateSuccessState(this.updateUserDataResponseEntity);
}



class UserUpdateErrorState extends UserUpdateState {
  Failures failures ;
  UserUpdateErrorState(this.failures);
}


class UpdatePasswordLoadingState extends UserUpdateState {}


class UpdatePasswordSuccessState extends UserUpdateState {
  UpdatePasswordResponseEntity updatePasswordResponseEntity;
  UpdatePasswordSuccessState(this.updatePasswordResponseEntity);
}



class UpdatePasswordErrorState extends UserUpdateState {
  Failures failures ;
  UpdatePasswordErrorState(this.failures);
}




class GetUserLoadingState extends UserUpdateState {}


class GetUserSuccessState extends UserUpdateState {
   GetAllUsersResponseEntity getAllUsersResponseEntity;
  GetUserSuccessState(this.getAllUsersResponseEntity);
}



class GetUserErrorState extends UserUpdateState {
  Failures failures ;
  GetUserErrorState(this.failures);
}


