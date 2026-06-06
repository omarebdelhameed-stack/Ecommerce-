import 'package:flutter/material.dart';
import '../../../core/resource/app_text.dart';
import '../../../core/resource/color_app_ecommerce.dart';
import '../../../core/resource/images.dart';
import '../../../core/resource/validator_text_app.dart';
import '../../../core/wiedget/castom_text_form_filed.dart';
import '../../../core/wiedget/elevated_button_app.dart';

class SignUp extends StatelessWidget {
  TextEditingController email =  TextEditingController();
  TextEditingController name =  TextEditingController();
  TextEditingController phone =  TextEditingController();
  TextEditingController rePassword =  TextEditingController();
  TextEditingController password =  TextEditingController();
  static String routeName = "Sing Up";

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: ColorAppEcommerce.darkBlueColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height:MediaQuery.of(context).size.height*0.02,),
                  Image.asset(AppImages.routeImage,
                  height: MediaQuery.of(context).size.height*0.2,
                   width: MediaQuery.of(context).size.width*0.2,
                  ),
                  SizedBox(height:MediaQuery.of(context).size.height*0.02,),
                  Text(AuthText.userName,
                    style: Theme.of(context).textTheme.bodySmall
                    ),
                  SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                  castomTextFormFiled(
                      label: AuthText.enterName,
                      validator: (name){
                        return ValidatorTextApp.validatorName(name!);
                      },
                      textEditingController: name,
                    textInputType: TextInputType.text,
                  ),
                  SizedBox(height:MediaQuery.of(context).size.height*0.02,),
                  Text(AuthText.email,
                      style: Theme.of(context).textTheme.bodySmall
                  ),
                  SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                  castomTextFormFiled(
                    label: AuthText.enterEmail,
                    validator: (email){
                      return ValidatorTextApp.validatorEmail(email!);
                    },
                    textEditingController: email,
                    textInputType: TextInputType.emailAddress,
                  ),
                  SizedBox(height:MediaQuery.of(context).size.height*0.02,),
                  Text(AuthText.phone,
                      style: Theme.of(context).textTheme.bodySmall
                  ),
                  SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                  castomTextFormFiled(
                    label: AuthText.enterPhone,
                    validator: (phone){
                      return ValidatorTextApp.validatorPhone(phone!);
                    },
                    textEditingController: phone,
                    textInputType: TextInputType.phone,
                  ),
                  SizedBox(height:MediaQuery.of(context).size.height*0.02,),
                  Text(AuthText.password,
                      style: Theme.of(context).textTheme.bodySmall
                  ),
                  SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                  castomTextFormFiled(
                    label: AuthText.enterPassword,
                    validator: (password){
                      return ValidatorTextApp.validatorPassword(password!);
                    },
                    textEditingController: password,
                    textInputType: TextInputType.text,
                    icon: Icon(Icons.remove_red_eye_outlined),
                  ),

                  SizedBox(height:MediaQuery.of(context).size.height*0.02,),
                  Text(AuthText.rePassword,
                      style: Theme.of(context).textTheme.bodySmall
                  ),
                  SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                  castomTextFormFiled(
                    label: AuthText.enterRePassword,
                    validator: (rePassword){
                      return ValidatorTextApp.validatorRePassword(rePassword!,password.text);
                    },
                    textEditingController: rePassword,
                    textInputType: TextInputType.text,
                    icon: Icon(Icons.remove_red_eye_outlined),
                  ),
                  SizedBox(height:MediaQuery.of(context).size.height*0.07,),

                  ElevatedButtonApp(
                      function: (){},
                      buttonName: AuthText.signUp
                  ),
                  SizedBox(height:MediaQuery.of(context).size.height*0.04,),
                ],
              ),
            ),
          ),
        ),
      ),
    ) ;
  }
}
