import 'package:e_commerce/e_commerce/core/resource/images.dart';
import 'package:e_commerce/e_commerce/core/widget/shared_preferences.dart';
import 'package:e_commerce/e_commerce/feature/auth/sign%20in/sign_in.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/profile_tab/cubit/user_update_state.dart';
import 'package:e_commerce/e_commerce/feature/homeScreen/profile_tab/cubit/user_update_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/resource/app_constants.dart';
import '../../../core/resource/app_text.dart';
import '../../../core/resource/color_app_ecommerce.dart';
import '../../../core/resource/validator_text_app.dart';
import '../../../core/widget/castom_text_form_filed.dart';
import '../../../core/widget/dialog_utils.dart';
import '../../../core/widget/elevated_button_app.dart';

class ProfileTab extends StatefulWidget {
  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  void initState() {
    super.initState();
    UserUpdateViewModel.get(context).getUser();
  }

  @override
  Widget build(BuildContext context) {
    var viewModel = UserUpdateViewModel.get(context);
    final size = MediaQuery.of(context).size;

    return BlocConsumer<UserUpdateViewModel, UserUpdateState>(
      listener: (context, state) {
        if (state is GetUserLoadingState || state is UserUpdateLoadingState) {
          // DialogUtils.showLoading(context);
        } else if (state is GetUserSuccessState) {
          // DialogUtils.hideLoading(context);
        } else if (state is UserUpdateSuccessState) {
          // DialogUtils.hideLoading(context);
        } else if (state is GetUserErrorState) {
          DialogUtils.showMessage(
            context: context,
            message: AppConstants.error,
            negAction: () {},
            negActionName: "Ok",
          );
        } else if (state is UserUpdateErrorState) {
          DialogUtils.showMessage(
            context: context,
            message: AppConstants.error,
            negAction: () {},
            negActionName: "ok",
          );
        }
      },
      builder: (context, state) {
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.04,
              vertical: size.height * 0.01,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Logout Icon
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: () {
                      SharedPreferencesUtils.removeData('token');
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        SignIn.routeName,
                            (route) => false,
                      );
                    },
                    icon: Icon(
                      Icons.logout,
                      size: size.width * 0.065,
                      color: ColorAppEcommerce.darkBlueColor,
                    ),
                  ),
                ),

                Text(
                  AuthText.changeNameEmail,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: ColorAppEcommerce.darkBlueColor,
                  ),
                ),

                SizedBox(height: size.height * 0.008),

                // ---------------- Name & Email Form ----------------
                Form(
                  key: viewModel.formKey,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: ColorAppEcommerce.whiteColor,
                      border: Border.all(
                        color: ColorAppEcommerce.darkBlueColor,
                        width: 1.5,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: size.height * 0.01),

                          // User Name Label
                          Text(
                            AuthText.userName,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: ColorAppEcommerce.darkBlueColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                            ),
                            textAlign: TextAlign.left,
                          ),
                          SizedBox(height: size.height * 0.008),
                          /// User Name Input
                          castomTextFormFiled(
                            color: ColorAppEcommerce.darkBlueColor,
                            label: AuthText.enterName,
                            validator: (name) {
                              return ValidatorTextApp.validatorName(name!);
                            },
                            textEditingController: viewModel.name,
                            textInputType: TextInputType.name,
                          ),

                          SizedBox(height: size.height * 0.025),

                          /// Email Label
                          Text(
                            AuthText.email,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: ColorAppEcommerce.darkBlueColor,
                              fontSize: 18,
                            ),
                            textAlign: TextAlign.left,
                          ),

                          SizedBox(height: size.height * 0.008),

                          // Email Input
                          castomTextFormFiled(
                            color: ColorAppEcommerce.darkBlueColor,
                            label: AuthText.enterEmail,
                            validator: (email) {
                              return ValidatorTextApp.validatorEmail(email!);
                            },
                            textEditingController: viewModel.email,
                            textInputType: TextInputType.emailAddress,
                          ),

                          SizedBox(height: size.height * 0.02),

                          // Update Button
                          Center(
                            child: ElevatedButtonApp(
                              colorText: ColorAppEcommerce.whiteColor,
                              color: ColorAppEcommerce.darkBlueColor,
                              function: () {
                                if (viewModel.formKey.currentState!.validate()) {
                                  viewModel.UpdateEmail();
                                }
                              },
                              buttonName: AppConstants.updateProfile,
                            ),
                          ),

                          SizedBox(height: size.height * 0.02),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: size.height * 0.02),

                Text(
                  AuthText.changePassword,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: ColorAppEcommerce.darkBlueColor,
                  ),
                ),

                SizedBox(height: size.height * 0.008),

                // ---------------- Password Form ----------------
                Form(
                  key: viewModel.formKeyPassword,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: ColorAppEcommerce.whiteColor,
                      border: Border.all(
                        color: ColorAppEcommerce.darkBlueColor,
                        width: 1.5,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AuthText.currentPassword,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: ColorAppEcommerce.darkBlueColor,
                              fontSize: 18,
                            ),
                            textAlign: TextAlign.left,
                          ),

                          SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                          castomTextFormFiled(
                            color: ColorAppEcommerce.darkBlueColor,
                            label: AuthText.enterCurrentPassword,
                            validator: (password) {
                              print("currentPassword Validator");
                              return ValidatorTextApp.validatorPassword(password!);
                            },
                            textEditingController: viewModel.currentPassword,
                            textInputType: TextInputType.phone,
                          ),
                          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                          Text(
                            AuthText.password,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: ColorAppEcommerce.darkBlueColor,
                              fontSize: 18,
                            ),
                            textAlign: TextAlign.left,
                          ),

                          SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                          castomTextFormFiled(
                            color: ColorAppEcommerce.darkBlueColor,
                            label: AuthText.enterPassword,
                            validator: (password) {
                              print("Pass Validator");
                              return ValidatorTextApp.validatorPassword(password!);
                            },
                            textEditingController: viewModel.password,
                            textInputType: TextInputType.text,
                            icon: Image.asset(IconImages.hideIcon),
                            obscureText: viewModel.obscurePassword,
                            obscure: () {
                              viewModel.obscure();
                              setState(() {});
                            },
                          ),
                          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                          Text(
                            AuthText.rePassword,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: ColorAppEcommerce.darkBlueColor,
                              fontSize: 18,
                            ),
                            textAlign: TextAlign.left,
                          ),

                          SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                          castomTextFormFiled(
                            color: ColorAppEcommerce.darkBlueColor,
                            label: AuthText.enterRePassword,
                            validator: (rePassword) {
                              print("re Validator");
                              return ValidatorTextApp.validatorRePassword(
                                rePassword!,
                                viewModel.password.text,
                              );
                            },
                            textEditingController: viewModel.rePassword,
                            textInputType: TextInputType.text,
                            icon: Image.asset(IconImages.hideIcon),
                            obscureText: viewModel.obscureRePassword,
                            obscure: () {
                              viewModel.obscureRe();
                              setState(() {});
                            },
                          ),
                          SizedBox(height: MediaQuery.of(context).size.height * 0.02),

                          // Update Button
                          Center(
                            child: ElevatedButtonApp(
                              colorText: ColorAppEcommerce.whiteColor,
                              color: ColorAppEcommerce.darkBlueColor,
                              function: () {
                                if (viewModel.formKeyPassword.currentState!.validate()) {
                                  viewModel.updatePassword();
                                }
                              },
                              buttonName: AppConstants.updatePassword,
                            ),
                          ),

                          SizedBox(height: size.height * 0.01),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}