import 'package:bloc/bloc.dart';
import 'package:e_commerce/e_commerce/domain/entities/update_user_response_entity.dart' hide UserEntity;
import 'package:e_commerce/e_commerce/domain/use_case/get_all_users.dart';
import 'package:e_commerce/e_commerce/domain/use_case/update_password_use_case.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/profile_tab/cubit/user_update_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widget/shared_preferences.dart';
import '../../../../data/model/get_all_users_response_dto.dart';
import '../../../../domain/entities/get_all_users_response_entity.dart';
import '../../../../domain/failures.dart';
import '../../../../domain/use_case/update_user_data_use_case.dart';
import 'package:jwt_decoder/jwt_decoder.dart';


class UserUpdateViewModel extends Cubit<UserUpdateState> {
  GetAllUsers getAllUsers;
  UpdateUserDataUseCase updateUserDataUseCase;
  UpdatePasswordUseCase updatePasswordUseCase;
  static UserUpdateViewModel  get(context) => BlocProvider.of(context);

  UserUpdateViewModel(this.getAllUsers,this.updateUserDataUseCase,this.updatePasswordUseCase):
        super(UserUpdateInitialStateState());
  List<UserEntity> users = [];
  String nameText = "" ;
  String emailText  = "" ;
  TextEditingController email =  TextEditingController();
  TextEditingController name =  TextEditingController();
  TextEditingController currentPassword =  TextEditingController();
  TextEditingController rePassword =  TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  GlobalKey<FormState> formKeyPassword = GlobalKey<FormState>();

  bool obscurePassword = true;
  bool obscureRePassword = true;

  void obscure( ){
    obscurePassword = !obscurePassword;
    emit(UserUpdateInitialStateState());
  }

  void obscureRe( ){
    obscureRePassword = !obscureRePassword;
    emit(UserUpdateInitialStateState());
  }

  UpdateEmail()async{
    emit(UserUpdateLoadingState());
    var either = await updateUserDataUseCase.invoke(name.text, email.text,);
    either.fold(
            (failures) {
          emit(UserUpdateErrorState(failures));
        },
            (response)
        {
          emit(UserUpdateSuccessState(response));
          print("updateSusses");
        });
  }

  getUser() async {
    emit(GetUserLoadingState());

    var token = SharedPreferencesUtils.getData('token');

    if (token != null && token.toString().isNotEmpty) {
      Map<String, dynamic> decodedToken = JwtDecoder.decode(token.toString());
      String? currentUserId =
          decodedToken['id']?.toString() ?? decodedToken['_id']?.toString();

      debugPrint('🆔 currentUserId from token: $currentUserId');

      var either = await getAllUsers.invoke();
      either.fold(
            (failures) {
          emit(GetUserErrorState(failures));
        },
            (response) {
          users = response.users ?? [];
          debugPrint('👥 users from API: ${users.map((u) => "${u.id} (${u.name})").toList()}');

          var currentUser = users.firstWhere(
                (u) => u.id?.trim() == currentUserId?.trim(),
            orElse: () => UserDto(),
          );

          debugPrint('✅ matched user -> id: ${currentUser.id}, name: ${currentUser.name}');

          if (currentUser.id != null) {
            nameText = currentUser.name ?? '';
            emailText = currentUser.email ?? '';
            name.text = nameText;
            email.text = emailText;
          }
          emit(GetUserSuccessState(response));
        },
      );
    } else {
      emit(GetUserErrorState(ServerError(errorMessage: "Token not found")));
    }
  }

  void updatePassword()async{
    if (state is UserUpdateLoadingState) return;
    emit(UserUpdateLoadingState());
    var either = await updatePasswordUseCase.invoke(currentPassword.text,
        password.text, rePassword.text);
    either.fold(
            (failures) {
          emit(UpdatePasswordErrorState(failures));
        },
            (response){

          emit(UpdatePasswordSuccessState(response));
          currentPassword.clear();
          password.clear();
          rePassword.clear();
        });

  }
}