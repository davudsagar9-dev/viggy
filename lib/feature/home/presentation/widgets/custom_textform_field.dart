import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

// ignore: must_be_immutable
class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final bool isObscure;
  final Icon icon;
  final String hintText;
  final bool isPassword;
  final Icon? suffixIcon;
  final VoidCallback? onSuffixIconTap;
  String? Function(String?)? validator;
  CustomTextFormField({
    super.key,
    required this.hintText,
    this.validator,
    required this.icon,
    required this.isObscure,
    this.isPassword = false,
    this.suffixIcon,
    this.onSuffixIconTap,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword ? isObscure : false,
      validator: validator,
      style: ts16CFFFW400,
      cursorColor: colorFFF,
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: ts16CFFFW400,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30.r)),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.r),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.r),
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.r),
          borderSide: BorderSide(color: Colors.white),
        ),
        prefixIcon: icon,
        suffixIcon: isPassword
            ? GestureDetector(onTap: onSuffixIconTap, child: suffixIcon)
            : null,
      ),
    );
  }
}
