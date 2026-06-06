
import 'app_text.dart';

class ValidatorTextApp{
  static String? validatorName (String name){
    if( name ==  null || name == name.trim().isEmpty){
      return AuthText.isEmptyName;
    }
    return null ;
  }


  static String? validatorEmail (String email){
    if( email == null ||email == email.trim().isEmpty){
      return AuthText.isEmptyEmail;
    }
    final bool emailValid =
    RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(email);
    if(!emailValid ){
      return 'Email not valid';
    }
    return null ;
  }

  static String? validatorPassword (String password){
    if( password == null ||password == password.trim().isEmpty){
      return AuthText.isEmptyPassword;
    }

    if(password.length > 6){
      return AuthText.PasswordNotValid;
    }
    return null ;
  }

  static String? validatorRePassword (String rePassword , String password){
    if( rePassword == null ||rePassword == rePassword.trim().isEmpty){
      return AuthText.isEmptyPassword;
    }

    if(rePassword != password){
      return AuthText.rePasswordNotValid;
    }

    return null ;
  }

  static String? validatorPhone (String phone){
    if( phone == null ||phone == phone.trim().isEmpty){
      return AuthText.isEmptyPassword;
    }

    if(phone.length > 11){
      return AuthText.PhoneNotValid;
    }
    return null ;
  }


}