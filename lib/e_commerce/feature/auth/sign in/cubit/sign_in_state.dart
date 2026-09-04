

import '../../../../domain/entities/sign_in_response_entity.dart';
import '../../../../domain/failures.dart';

abstract class LoginState {}

class LoginInitState extends LoginState {}

class LoginLoadingState extends LoginState {}

class LoginErrorState extends LoginState {
  final Failures failures;

  LoginErrorState(this.failures);
}

class LoginSuccessState extends LoginState {
  final SignInResponseEntity signInResponseEntity;

  LoginSuccessState({
    required this.signInResponseEntity,
  });
}