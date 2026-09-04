import 'package:e_commerce/e_commerce/feature/homeScreen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:e_commerce/e_commerce/domain/use_case/sign_up_use_case.dart';
import 'sign_up_state.dart';

class RegisterScreenViewModel extends Cubit<RegisterStates> {
  final SignUpUseCase signUpUseCase;

  RegisterScreenViewModel({
    required this.signUpUseCase,
  }) : super(RegisterInitState());

  // Controllers
  TextEditingController name = TextEditingController(text:'ali');
  TextEditingController email = TextEditingController(text: 'mohamed5421@okoll.com');
  TextEditingController phone = TextEditingController(text: "01027359494");
  TextEditingController password = TextEditingController(text: "ali mohamed");
  TextEditingController rePassword = TextEditingController(text: "ali mohamed");

  // Form
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Password
  bool obscureText = false;

  void obscure() {
    obscureText = !obscureText;
    emit(RegisterInitState());
  }

  Future<void> signUp(context) async {
    emit(RegisterLoadingState());

    final either = await signUpUseCase.invoke(
      name.text,
      email.text,
      password.text,
      rePassword.text,
      phone.text,
    );

    either.fold(
          (failures) {
        emit(RegisterErrorState(failures));
      },
          (response) {

        emit(
          RegisterSuccessState(
            response: response,
          ),
        );
        Navigator.pushNamed(context,HomeScreen.routeName);
      },
    );
  }


}