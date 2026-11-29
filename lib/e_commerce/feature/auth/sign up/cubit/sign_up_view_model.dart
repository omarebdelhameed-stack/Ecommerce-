import 'package:e_commerce/e_commerce/feature/homeScreen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:e_commerce/e_commerce/domain/use_case/sign_up_use_case.dart';
import '../../../../core/widget/shared_preferences.dart';
import 'sign_up_state.dart';

class RegisterScreenViewModel extends Cubit<RegisterStates> {
  final SignUpUseCase signUpUseCase;

  RegisterScreenViewModel({
    required this.signUpUseCase,
  }) : super(RegisterInitState());

  // Controllers
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController rePassword = TextEditingController();
  // Form
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Password
  bool obscurePassword = true;
  bool obscureRePassword = true;

  void obscure() {
    obscurePassword = !obscurePassword;
    emit(RegisterInitState());
  }

  void obscureRe() {
    obscureRePassword = !obscureRePassword;
    emit(RegisterInitState());
  }

  Future<void> signUp(context) async {
    emit(RegisterLoadingState());

    final either = await signUpUseCase.invoke(name.text, email.text,
        phone.text, password.text,
        rePassword.text);

    either.fold(
          (failures) {
        emit(RegisterErrorState(failures));
      },
          (response) {
        SharedPreferencesUtils.saveData(
          key: 'token',
          value: response.token,
        );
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