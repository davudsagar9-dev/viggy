import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/core/helper/image_picker_helper.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/feature/auth/presentation/provider/auth_provider.dart';
import 'package:viggy/feature/home/presentation/screens/main_screen.dart';
import 'package:viggy/feature/home/presentation/widgets/custom_textform_field.dart';
import 'package:viggy/feature/home/presentation/widgets/primary_button.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_validators.dart';
import '../../../core/services/hive_service.dart';

class RegisterPage extends ConsumerWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = GlobalKey<FormState>();
    final isObscure = ref.watch(isObscureProvider);
    final confirmPasswordObscure = ref.watch(confirmPasswordObscureProvider);
    final mobileController = ref.read(registerMobileProvider);
    final passwordController = ref.read(registerPasswordProvider);
    final nameController = ref.read(registerNameProvider);
    final confirmPasswordController = ref.read(registerConfirmPasswordProvider);
    final profileImage = ref.watch(profileImageProvider);
    final isLoading = ref.watch(loadingProvider);
    return Form(
      key: formKey,
      child: Scaffold(
        backgroundColor: color000,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () async {
                  pickProfileImage(ref: ref);
                },
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                      radius: 75.r,
                      backgroundColor: color2A2A2A,
                      backgroundImage: profileImage != null
                          ? FileImage(profileImage)
                          : null,
                      child: profileImage == null
                          ? Icon(Icons.person, size: 50.r, color: colorFFF)
                          : null,
                    ),
                    CircleAvatar(
                      radius: 16.r,
                      backgroundColor: colorFFF,
                      child: Icon(
                        Icons.camera_alt,
                        size: 16.r,
                        color: color000,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),
              CustomTextFormField(
                hintText: 'Full Name',
                icon: Icon(Icons.person, color: colorFFF),
                isObscure: false,
                controller: nameController,
                validator: validateName,
              ),
              SizedBox(height: 20.h),

              CustomTextFormField(
                validator: validatePhone,
                hintText: 'Mobile Number',
                icon: Icon(Icons.phone, color: colorFFF),
                isObscure: false,
                controller: mobileController,
              ),
              SizedBox(height: 20.h),
              CustomTextFormField(
                hintText: 'Password',
                validator: validateOldPassword,
                icon: Icon(Icons.password, color: colorFFF),
                isObscure: isObscure,
                controller: passwordController,
                isPassword: true,
                onSuffixIconTap: () {
                  ref.read(isObscureProvider.notifier).state = !isObscure;
                },
                suffixIcon: Icon(
                  isObscure ? Icons.visibility_off : Icons.visibility,
                  color: colorFFF,
                ),
              ),
              SizedBox(height: 20.h),
              CustomTextFormField(
                hintText: 'Confirm Password',
                icon: Icon(Icons.password, color: colorFFF),
                isObscure: confirmPasswordObscure,
                controller: confirmPasswordController,
                validator: (value) {
                  final oldPassword = passwordController.text;
                  if (value == null || value.isEmpty) {
                    return 'Confirm Password is required.';
                  } else {
                    if (value != oldPassword) {
                      return 'Passwords do not match.';
                    }
                  }
                  // return null;
                },
                isPassword: true,
                onSuffixIconTap: () {
                  ref.read(confirmPasswordObscureProvider.notifier).state =
                      !confirmPasswordObscure;
                },
                suffixIcon: Icon(
                  confirmPasswordObscure
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: colorFFF,
                ),
              ),
              SizedBox(height: 20.h),

              PrimaryButton(
                label: 'Register',
                isLoading: isLoading,
                isEnabled: isLoading ? false : true,
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    ref.read(loadingProvider.notifier).state = true;
                    Uint8List? imageBytes;
                    if (profileImage != null) {
                      imageBytes = await profileImage.readAsBytes();
                    }
                    final success = await Future.delayed(
                      Duration(seconds: 2),
                      () => HiveService.register(
                        mobile: mobileController.text.trim(),
                        password: passwordController.text.trim(),
                        name: nameController.text.trim(),
                        imageBytes: imageBytes,
                      ),
                    );
                    ref.read(loadingProvider.notifier).state = false;
                    if (success) {
                      mobileController.clear();
                      passwordController.clear();
                      nameController.clear();
                      ref.read(profileImageProvider.notifier).state = null;
                      confirmPasswordController.clear();
                      ref.read(bottomNavIndexProvider.notifier).state = 0;
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => MainScreen()),
                        (route) => false,
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("User already exists")),
                      );
                    }
                  }
                },
              ),
              SizedBox(height: 20.h),

              PrimaryButton(
                label: 'Back to Login',
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
