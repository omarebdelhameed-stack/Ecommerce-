import 'package:e_commerce/e_commerce/core/resource/app_constants.dart';
import 'package:e_commerce/e_commerce/core/resource/color_app_ecommerce.dart';
import 'package:flutter/material.dart';

class DialogUtils {
  static void showLoading(BuildContext context){
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context){
          return AlertDialog(
            content: Row(
              children: [
                CircularProgressIndicator(),
                Padding(
                  padding:  EdgeInsets.all(8.0),
                  child: Text(AppConstants.loading,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: ColorAppEcommerce.blackColor
                    ),
                  ),
                ),
              ],
            ),
          );
        }
    );
  }
  static void hideLoading(BuildContext context){
    Navigator.of(context, rootNavigator: true).pop();
  }
  static void showMessage({required BuildContext context ,required String message ,String? title,
    String? negActionName, Function? negAction,
    String? potActionName , Function? posAction,
  }){
    List<Widget> actions = [];
    if(potActionName!= null){
      actions.add(TextButton(onPressed: (){
        Navigator.of(context, rootNavigator: true).pop();
        posAction?.call();
      },
          child: Text(potActionName,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: ColorAppEcommerce.blackColor
              ))));
    }
    if(negActionName!= null){
      actions.add(TextButton(onPressed:(){
        Navigator.of(context, rootNavigator: true).pop();
        negAction?.call();
      },
          child: Text(negActionName,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: ColorAppEcommerce.blackColor
              ))));
    }
    showDialog(
        context: context,
        builder: (context){
          return AlertDialog(
            content: Text(message,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: ColorAppEcommerce.blackColor
              )
              ,),
            title: Text(title ?? AppConstants.title),
            actions: actions,
          );
        }
    );
  }
}