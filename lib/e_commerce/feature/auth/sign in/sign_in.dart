

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/resource/app_text.dart';
import '../../../core/resource/color_app_ecommerce.dart';
import '../../../core/resource/images.dart';
import '../../../core/resource/validator_text_app.dart';
import '../../../core/wiedget/castom_text_form_filed.dart';
import '../../../core/wiedget/elevated_button_app.dart';
import '../../../core/wiedget/text_button_app.dart';
import '../sign up/sign_up.dart';

class SignIn extends StatelessWidget {
  static String routeName = "LogIn";
  TextEditingController email =  TextEditingController();
  TextEditingController password =  TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorAppEcommerce.darkBlueColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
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
                Text(AuthText.welcome,
                  style: Theme.of(context).textTheme.bodyLarge,),
                SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                Text(AuthText.pleaseSignIn,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: ColorAppEcommerce.whiteColor
                  ),),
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
                Text(AuthText.password,
                    style: Theme.of(context).textTheme.bodySmall
                ),
                SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                castomTextFormFiled(
                    label: AuthText.enterPassword,
                    validator: (password){
                      return ValidatorTextApp.validatorEmail(password!);
                    },
                    textEditingController: password,
                  textInputType: TextInputType.phone,
                    icon:Icon(Icons.remove_red_eye_outlined) ,
                ),
                SizedBox(height:MediaQuery.of(context).size.height*0.001,),
                Container(
                  margin: EdgeInsets.only(
                      left: MediaQuery.of(context).size.width*0.5),
                  child: TextButtonApp(
                      function: (){},
                      buttonName: AuthText.forgotPassword
                  ),
                ),
                SizedBox(height:MediaQuery.of(context).size.height*0.03,),
                  
                ElevatedButtonApp(
                    function: (){},
                    buttonName: AuthText.signIn
                ),
                SizedBox(height:MediaQuery.of(context).size.height*0.02,),
                Row(
                  children: [
                    Text(AuthText.DoNotHaveAccount,
                      style:Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: ColorAppEcommerce.whiteColor
                      ),),
                    TextButtonApp(function: (){
                      Navigator.pushNamed(context, SignUp.routeName);
                    },
                        buttonName: AuthText.createAcc,),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    ) ;
  }
}
