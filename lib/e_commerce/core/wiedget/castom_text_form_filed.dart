import 'package:flutter/material.dart';

import '../resource/color_app_ecommerce.dart';

class castomTextFormFiled extends StatelessWidget {
  String label;
  String? Function(String?) validator ;
  VoidCallback? onTap;
  TextInputType textInputType;
  Icon? icon;
  bool obscureText;
  TextEditingController textEditingController;
  castomTextFormFiled({required this.label ,
    required this.validator , this.icon, this.textInputType = TextInputType.text,
    required this.textEditingController,this.onTap,
    this.obscureText = false
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: ColorAppEcommerce.blackColor
        ),
        obscureText:obscureText ,
        decoration: InputDecoration(
          filled: true,
          fillColor: ColorAppEcommerce.whiteColor,
          hintText:label ,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: ColorAppEcommerce.whiteColor,
              width: 2,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
                color: ColorAppEcommerce.whiteColor,
                width: 2

        ),
      ),
          errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                  color: ColorAppEcommerce.redColor,
                  width: 2

              )
      ),
          focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                  color: ColorAppEcommerce.redColor,
                  width: 2
              )
          ),
            suffixIcon: IconButton(onPressed: onTap, icon: icon??Text("")),
    ),
        validator:validator,
        keyboardType: textInputType,
        controller: textEditingController,

      ),

    );

  }
}
