import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:viggy/feature/auth/presentation/login_page.dart';
import 'package:viggy/feature/home/presentation/widgets/primary_button.dart';
import 'package:viggy/utils/app_colors.dart';

import 'package:viggy/utils/app_text_style.dart';

Future<dynamic> showGeneralPopup({
  required BuildContext context,
  required String lottieAssetUrl,
  required String popupText,

  required String blueButtonText,

  Color? barrierColor,
  required String whiteButtonText,

  bool isBlueButtonLoading = false,
  required void Function() onPressedBlueButton,
  void Function()? onPressedWhiteButton,
  double? lottieWidth,
  double? lottieHeight,
}) {
  // Close any existing dialog first
  ScaffoldMessenger.of(context).clearSnackBars();
  Navigator.of(
    context,
  ).popUntil((route) => !route.isCurrent || route is! PopupRoute);

  return showDialog(
    barrierDismissible: false,
    barrierColor: barrierColor,
    context: context,
    builder: (context) => SizedBox(
      height: 200.h,
      child: Dialog(
        backgroundColor: color2A2A2A,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 30.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: lottieWidth ?? 100.r,
                height: lottieHeight ?? 100.r,
                child: Lottie.asset(lottieAssetUrl),
              ),
              // SizedBox(height: 6.h),
              Text(
                popupText,
                textAlign: TextAlign.center,
                style: ts20CFFBFOOW600,
              ),
              SizedBox(height: 20.h),
              PrimaryButton(
                label: blueButtonText,
                onPressed: onPressedBlueButton,
              ),
              if (whiteButtonText != "") SizedBox(height: 10.h),
              if (whiteButtonText != "")
                PrimaryButton(
                  label: whiteButtonText,
                  onPressed:
                      onPressedWhiteButton ?? () => Navigator.pop(context),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}
