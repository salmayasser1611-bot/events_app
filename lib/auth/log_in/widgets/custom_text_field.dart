import 'package:events_app/providers/theme_provider.dart';
import 'package:events_app/utils/app_colors.dart';
import 'package:events_app/utils/app_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
typedef OnChanged=void Function(String);
class CustomTextField extends StatelessWidget {
  final String hintText;
 final Widget? prefixIcon;
 final Widget? suffixIcon;
 final bool isPasssword;
 final int maxLines;
 TextInputType keyboardType;
  String? Function(String?)?validator;
  void Function(String)?onChanged;
  TextEditingController?controller;
   CustomTextField({
     required this.hintText,
     this.prefixIcon,
     this.suffixIcon,
     this.isPasssword=false,
      this.onChanged,
     this.maxLines=1,
     this.validator,
     this.controller,
     this.keyboardType=TextInputType.text
   });
  @override
  Widget build(BuildContext context) {
    var themeProvider=Provider.of<ThemeProvider>(context);
    return TextFormField(
      maxLines: maxLines,
      controller: controller,
      onChanged: onChanged ,
      cursorColor:Theme.of(context).dividerColor ,
      obscureText: isPasssword,
      validator: validator,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        hintText: hintText,
        hintStyle:Theme.of(context).textTheme.bodyLarge,
        enabledBorder: _buildInputDecoration(context),
        focusedBorder: _buildInputDecoration(context),
        errorBorder:_buildInputDecoration(context,error: true),
        focusedErrorBorder: _buildInputDecoration(context,error: true),
      ),
    );
  }
  OutlineInputBorder _buildInputDecoration(BuildContext context,{bool error=false}){
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: error?AppColors.redColor:Theme.of(context).dividerColor,
          width: 2,
        )
    );
  }
}
