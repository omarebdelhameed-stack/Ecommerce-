import 'package:e_commerce/e_commerce/core/resource/app_constants.dart';
import 'package:e_commerce/e_commerce/data/data_source/remote_data/auth_remote_dta_source_impl.dart';
import 'package:e_commerce/e_commerce/data/repository/auth_repository_impl.dart';
import 'package:e_commerce/e_commerce/domain/use_case/sign_up_use_case.dart';
import 'package:e_commerce/e_commerce/feature/auth/sign%20up/cubit/sign_up_state.dart';
import 'package:e_commerce/e_commerce/feature/auth/sign%20up/cubit/sign_up_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/resource/app_text.dart';
import '../../../core/resource/color_app_ecommerce.dart';
import '../../../core/resource/images.dart';
import '../../../core/resource/validator_text_app.dart';
import '../../../core/widget/castom_text_form_filed.dart';
import '../../../core/widget/dialog_utils.dart';
import '../../../core/widget/elevated_button_app.dart';

class SignUp extends StatefulWidget {
  static String routeName = "Sing Up";

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  RegisterScreenViewModel viewModel = RegisterScreenViewModel(
      signUpUseCase: SignUpUseCase(
          signUpRepository: AuthRepositoryImpl(
              authRemoteDataSource: AuthRemoteDataSourceImpl())));

  @override
  Widget build(BuildContext context){
    return BlocListener<RegisterScreenViewModel,RegisterStates>(
      bloc: viewModel,
      listener: (context, state) {
        if(state is RegisterSuccessState){
          DialogUtils.hideLoading(context);
          DialogUtils.showMessage(context: context,message:AppConstants.registerSuccess,
              potActionName: AppConstants.Ok ,posAction: (){},title: AppConstants.success);
        }else if(state is RegisterErrorState){
           DialogUtils.hideLoading(context);
           DialogUtils.showMessage(context: context,message:state.failures.errorMessage,
               potActionName: AppConstants.Ok ,posAction: (){},title: AppConstants.error);
        }else if (state is RegisterLoadingState){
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
                    Text(AuthText.userName,
                      style: Theme.of(context).textTheme.bodySmall
                      ),
                    SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                    castomTextFormFiled(
                      color: ColorAppEcommerce.whiteColor,
                        label: AuthText.enterName,
                        validator: (name){
                          print("name Validator");
                          return ValidatorTextApp.validatorName(name!);
                        },
                        textEditingController: viewModel.name,
                      textInputType: TextInputType.text,
                    ),
                    SizedBox(height:MediaQuery.of(context).size.height*0.02,),
                    Text(AuthText.email,
                        style: Theme.of(context).textTheme.bodySmall
                    ),
                    SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                    castomTextFormFiled(
                      color: ColorAppEcommerce.whiteColor,
                      label: AuthText.enterEmail,
                      validator: (email){
                        print("email Validator");
                        return ValidatorTextApp.validatorEmail(email!);
                      },
                      textEditingController:viewModel.email,
                      textInputType: TextInputType.emailAddress,
                    ),
                    SizedBox(height:MediaQuery.of(context).size.height*0.02,),
                    Text(AuthText.phone,
                        style: Theme.of(context).textTheme.bodySmall
                    ),
                    SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                    castomTextFormFiled(
                      color: ColorAppEcommerce.whiteColor,
                      label: AuthText.enterPhone,
                      validator: (phone){
                        print("Phone Validator");

                        return ValidatorTextApp.validatorPhone(phone!);
                      },
                      textEditingController: viewModel.phone,
                      textInputType: TextInputType.phone,
                    ),
                    SizedBox(height:MediaQuery.of(context).size.height*0.02,),
                    Text(AuthText.password,
                        style: Theme.of(context).textTheme.bodySmall
                    ),
                    SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                    castomTextFormFiled(
                      color: ColorAppEcommerce.whiteColor,
                      label: AuthText.enterPassword,
                      validator: (password){
                        print("Pass Validator");

                        return ValidatorTextApp.validatorPassword(password!);
                      },
                      textEditingController:viewModel.password,
                      textInputType: TextInputType.text,

                      icon: Image.asset(IconImages.hideIcon),
                      obscureText:viewModel.obscureText,
                      obscure:(){
                        viewModel.obscure();
                        setState(() {});
                      },
                    ),

                    SizedBox(height:MediaQuery.of(context).size.height*0.02,),
                    Text(AuthText.rePassword,
                        style: Theme.of(context).textTheme.bodySmall
                    ),
                    SizedBox(height:MediaQuery.of(context).size.height*0.01,),
                    castomTextFormFiled(
                      color: ColorAppEcommerce.whiteColor,
                      label: AuthText.enterRePassword,
                      validator: (rePassword){
                        print("re Validator");
                        return ValidatorTextApp.validatorRePassword(rePassword!,viewModel.password.text);
                      },
                      textEditingController: viewModel.rePassword,
                      textInputType: TextInputType.text,
                      icon: Image.asset(IconImages.hideIcon),
                      obscureText:viewModel.obscureText,
                      obscure:(){
                        viewModel.obscure();
                        setState(() {});
                        },
                    ),
                    SizedBox(height:MediaQuery.of(context).size.height*0.07,),

                    ElevatedButtonApp(
                        colorText:ColorAppEcommerce.darkBlueColor ,
                        color:ColorAppEcommerce.whiteColor,
                        function: (){
                          if(viewModel.formKey.currentState!.validate()){
                            viewModel.signUp(context);
                          }
                        },
                        buttonName: AuthText.signUp
                    ),
                    SizedBox(height:MediaQuery.of(context).size.height*0.04,),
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
