import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/feature/auth/presentation/register_page.dart';
import 'package:viggy/feature/auth/presentation/provider/auth_provider.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/feature/home/presentation/screens/main_screen.dart';
import 'package:viggy/feature/home/presentation/widgets/custom_textform_field.dart';
import 'package:viggy/feature/home/presentation/widgets/primary_button.dart';
import 'package:viggy/utils/app_colors.dart';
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
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    ref.read(loadingProvider.notifier).state = true;
                    final success = await Future.delayed(
                      const Duration(seconds: 2),
                      () => HiveService.login(
                        mobile: mobileController.text.trim(),
                        password: passwordController.text.trim(),
                      ),
                    );
                    ref.read(loadingProvider.notifier).state = false;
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
