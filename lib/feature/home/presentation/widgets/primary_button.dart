import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isEnabled;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final bool disabled = !isEnabled || isLoading;
    return SizedBox(
      width: 1.sw,
      height: 60.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: disabled
              ? colorFFC107.withOpacity(0.6)
              : colorFFC107,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.r),
          ),
          elevation: 4,
        ),
        onPressed: () {
          if (!disabled) {
            onPressed?.call();
          }
        },
        child: isLoading
            ? CupertinoActivityIndicator(color: colorFFF)
            : Text(label, style: ts18C000W700),
      ),
    );
  }
}
