import 'package:flutter/material.dart';

import '../resource/color_app_ecommerce.dart';

class castomTextFormFiled extends StatelessWidget {
  String label;
  String? Function(String?) validator;

  Function? obscure;
  TextInputType? textInputType;
  Image? icon;
  bool obscureText;
  Color color;
  TextEditingController textEditingController;

  castomTextFormFiled({required this.label ,required this.color,
    required this.validator , this.icon, this.textInputType = TextInputType.text,
    required this.textEditingController,this.obscure,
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
              color: color,
              width: 2,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
                color: color,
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
            suffixIcon:icon!= null ? IconButton(onPressed:(){
              obscure?.call();
            }, icon: icon!
    ):null,
        ),
         validator:validator,
         keyboardType: textInputType,
         controller: textEditingController,

      ),

    );

  }
}
