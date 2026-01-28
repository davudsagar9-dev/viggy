import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class FilterChip1 extends StatelessWidget {
  final Icon icon;
  final String label;
  final bool isActive;
  const FilterChip1({
    super.key,
    required this.label,
    required this.icon,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      decoration: BoxDecoration(
        color: isActive ? colorFFF : color000,
        borderRadius: BorderRadius.circular(25.r),
        // border: Border.all(
        //   width: 10.w,
        //   color: isActive ? colorFFBFOO : colorFFF,
        // ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(width: 5.w),
            Text(label, style: isActive ? ts12C000W700 : ts12CFFFW700),
            SizedBox(width: 5.w),
            Center(child: icon),
          ],
        ),
      ),
    );
  }
}
