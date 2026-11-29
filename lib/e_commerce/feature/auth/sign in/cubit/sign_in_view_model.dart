import 'package:bloc/bloc.dart';
import 'package:e_commerce/e_commerce/domain/use_case/sign_in_use_case.dart';
import 'package:e_commerce/e_commerce/feature/auth/sign%20in/cubit/sign_in_state.dart';
import 'package:flutter/cupertino.dart';

import '../../../../core/widget/shared_preferences.dart';
import '../../../homeScreen/home_screen.dart';

class SignInViewModel extends Cubit<LoginState> {
  SignInUseCase useCase;

  TextEditingController email =
  TextEditingController();
  TextEditingController password =
  TextEditingController();


  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool obscurePassword = true;

  SignInViewModel({
    required this.useCase,
  }) : super(LoginInitState());


  login(context) async {
    emit(LoginLoadingState());

    var either = await useCase.invoke(
      email.text,
      password.text,
    );

    either.fold(
          (failures) => emit(LoginErrorState(failures)),
          (response) {

        SharedPreferencesUtils.saveData(
          key: 'token',
          value: response.token,
        );

        emit(
          LoginSuccessState(
            signInResponseEntity: response,
          ),
        );
        Navigator.pushNamed(context,HomeScreen.routeName);
      },
    );
  }






  void obscure(){
    obscurePassword = !obscurePassword;
    emit(LoginInitState());
  }

}