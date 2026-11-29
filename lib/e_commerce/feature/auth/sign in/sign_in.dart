

import 'package:e_commerce/e_commerce/core/resource/app_constants.dart';
import 'package:e_commerce/e_commerce/core/widget/shared_preferences.dart';
import 'package:e_commerce/e_commerce/data/data_source/remote_data/auth_remote_dta_source_impl.dart';
import 'package:e_commerce/e_commerce/data/repository/auth_repository_impl.dart';
import 'package:e_commerce/e_commerce/domain/use_case/sign_in_use_case.dart';
import 'package:e_commerce/e_commerce/feature/auth/sign%20in/cubit/sign_in_state.dart';
import 'package:e_commerce/e_commerce/feature/auth/sign%20in/cubit/sign_in_view_model.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/home_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/resource/app_text.dart';
import '../../../core/resource/color_app_ecommerce.dart';
import '../../../core/resource/images.dart';
import '../../../core/resource/validator_text_app.dart';
import '../../../core/widget/castom_text_form_filed.dart';

import '../../../core/widget/dialog_utils.dart';
import '../../../core/widget/elevated_button_app.dart';
import '../../../core/widget/text_button_app.dart' show TextButtonApp;
import '../sign up/sign_up.dart';

class SignIn extends StatefulWidget {
  static String routeName = "LogIn";



  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {

  SignInViewModel viewModel = SignInViewModel(useCase: SignInUseCase(
      signInRepository: AuthRepositoryImpl(
          authRemoteDataSource: AuthRemoteDataSourceImpl()
      )));

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignInViewModel,LoginState>(
      bloc: viewModel,
      listener:(context,state){
        if(state is LoginSuccessState) {
          DialogUtils.hideLoading(context);
          SharedPreferencesUtils.saveData(key: 'token', value: state.signInResponseEntity.token);
          Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
        }else if(state is LoginErrorState){
          DialogUtils.hideLoading(context);
          DialogUtils.showMessage(context: context,
            message:state.failures.errorMessage ,
            title: AppConstants.error,
            negAction: (){},negActionName: AppConstants.Ok,
          );

        }else if(state is LoginLoadingState) {
          DialogUtils.showLoading(context);
        }
      },
      child: Scaffold(
        backgroundColor: ColorAppEcommerce.darkBlueColor,
        body: SafeArea(
          child: Form(
            key: viewModel.formKey,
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
                      style:Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: ColorAppEcommerce.whiteColor
                      ),),
                    SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                    Text(AuthText.pleaseSignIn,
                      style:Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: ColorAppEcommerce.whiteColor
                      ),),
                    SizedBox(height:MediaQuery.of(context).size.height*0.02,),
                    Text(AuthText.email,
                      style:Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: ColorAppEcommerce.whiteColor
                      ),),
                    SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                    castomTextFormFiled(
                      color:ColorAppEcommerce.whiteColor ,
                      label: AuthText.enterEmail,
                      validator: (email){
                        return ValidatorTextApp.validatorEmail(email!);
                      },
                      textEditingController:viewModel.email ,
                      textInputType: TextInputType.emailAddress,
                    ),
                    SizedBox(height:MediaQuery.of(context).size.height*0.02,),
                    Text(AuthText.password,
                      style:Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: ColorAppEcommerce.whiteColor
                      ),),
                    SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                    castomTextFormFiled(
                      color: ColorAppEcommerce.whiteColor,
                      label: AuthText.enterPassword,
                      validator: (password){
                        return ValidatorTextApp.validatorPassword(password!);
                      },
                      textEditingController:viewModel.password,
                      textInputType: TextInputType.phone,
                      obscureText: viewModel.obscurePassword,
                      obscure: (){
                        viewModel.obscure();
                        setState(() {

                        });
                      },
                      icon:Image.asset(IconImages.hideIcon),
                    ),
                    SizedBox(height:MediaQuery.of(context).size.height*0.001,),
                    Row(
                      children: [
                        Container(
                          margin: EdgeInsets.only(
                              left: MediaQuery.of(context).size.width*0.5),
                          child: TextButtonApp(
                              function: (){},
                              buttonName: AuthText.forgotPassword
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height:MediaQuery.of(context).size.height*0.03,),

                    ElevatedButtonApp(
                        colorText:ColorAppEcommerce.darkBlueColor ,
                        color:ColorAppEcommerce.whiteColor,
                        function: (){
                          if(viewModel.formKey.currentState!.validate()){
                            viewModel.login(context);
                          }
                        },
                        buttonName: AuthText.signIn
                    ),
                    SizedBox(height:MediaQuery.of(context).size.height*0.02,),
                    Row(
                      children: [
                        Expanded(
                          child: Text(AuthText.DoNotHaveAccount,
                            style:Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: ColorAppEcommerce.whiteColor
                            ),),
                        ),
                        Expanded(
                          child: TextButtonApp(function: (){
                            Navigator.pushNamed(context, SignUp.routeName);
                          },
                            buttonName: AuthText.createAcc,),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ) ;
  }
}