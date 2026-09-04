import 'package:bloc/bloc.dart';
import 'package:e_commerce/e_commerce/domain/use_case/sign_in_use_case.dart';
import 'package:e_commerce/e_commerce/feature/auth/sign%20in/cubit/sign_in_state.dart';
import 'package:flutter/cupertino.dart';

import '../../../../core/widget/shared_preferences.dart';
import '../../../homeScreen/home_screen.dart';

class SignInViewModel extends Cubit<LoginState> {
  SignInUseCase useCase;

  TextEditingController email =
  TextEditingController(text: "omar123456@ookok.com");

  TextEditingController password =
  TextEditingController(text: "01020566");

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool obscureText = false;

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



/// token =  eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjZhM2ZmMTI3ZmMzM2Q4MDAxMjI1NmJiOCIsIm5hbWUiOiJvbWFyIiwicm9sZSI6InVzZXIiLCJpYXQiOjE3ODY4MTIwMzksImV4cCI6MTc5NDU4ODAzOX0.LIX43_q-ja1b1cjwiJ-GB_MsCheB3wIAxEGoe2ajglM



  void obscure(){
    obscureText = !obscureText;
  }

}