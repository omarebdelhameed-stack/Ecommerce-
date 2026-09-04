

import '../../../../domain/entities/sign_up_response_entity.dart';
import '../../../../domain/failures.dart';

abstract class RegisterStates {}

class RegisterInitState extends RegisterStates {}

class RegisterLoadingState extends RegisterStates {}

class RegisterErrorState extends RegisterStates {
  final Failures failures;

  RegisterErrorState(this.failures);
}

class RegisterSuccessState extends RegisterStates {
  final SignUpResponseEntity response;

  RegisterSuccessState({
    required this.response,
  });
}