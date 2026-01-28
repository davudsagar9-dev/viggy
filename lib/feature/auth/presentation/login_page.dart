import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/feature/auth/presentation/register_page.dart';
import 'package:viggy/feature/auth/presentation/provider/auth_provider.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/feature/home/presentation/screens/main_screen.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';
import 'package:viggy/utils/app_validators.dart';

import '../../../core/services/hive_service.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isObscure = ref.watch(isObscureProvider);
    final mobileController = ref.read(mobileProvider);
    final passwordController = ref.read(passwordProvider);
    final formKey = GlobalKey<FormState>();
    return Form(
      key: formKey,
      child: Scaffold(
        backgroundColor: color000,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 1.sw,
                height: 200.h,
                child: Image.asset(
                  'assets/images/Gemini_Generated_Image_9eo08y9eo08y9eo0.png',
                ),
              ),
              SizedBox(height: 20.h),
              CustomTextFormField(
                hintText: 'Mobile Number',
                icon: Icon(Icons.phone, color: colorFFF),
                isObscure: false,
                controller: mobileController,
                validator: validatePhone,
              ),
              SizedBox(height: 20.h),
              CustomTextFormField(
                validator: validatePasswordLogin,
                hintText: 'Password',
                icon: Icon(Icons.password, color: colorFFF),
                isObscure: isObscure,
                isPassword: true,
                onSuffixIconTap: () {
                  ref.read(isObscureProvider.notifier).state = !isObscure;
                },
                suffixIcon: Icon(
                  isObscure ? Icons.visibility_off : Icons.visibility,
                  color: colorFFF,
                ),
                controller: passwordController,
              ),

              SizedBox(height: 20.h),
              PrimaryButton(
                label: 'Login',
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    final success = HiveService.login(
                      mobile: mobileController.text.trim(),
                      password: passwordController.text.trim(),
                    );
                    if (success) {
                      ref.read(bottomNavIndexProvider.notifier).state = 0;
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MainScreen()),
                      );

                      mobileController.clear();
                      passwordController.clear();
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Invalid mobile or password"),
                        ),
                      );
                    }
                  }
                },
              ),
              SizedBox(height: 20.h),
              PrimaryButton(
                label: 'Register',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RegisterPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 1.sw,
      height: 60.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorFFC107,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.r),
          ),
          elevation: 4,
        ),
        onPressed: onPressed,
        child: Text(label, style: ts18C000W700),
      ),
    );
  }
}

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
