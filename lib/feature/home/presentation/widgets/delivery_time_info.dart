import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class DeliveryTimeInfo extends StatelessWidget {
  final String label;
  final Icon icon;
  final String label2;
  const DeliveryTimeInfo({
    super.key,
    required this.label,
    required this.icon,
    required this.label2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      decoration: BoxDecoration(
        color: color000,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Row(
          children: [
            CircleAvatar(
              radius: 25.r,
              backgroundColor: color2A2A2A,
              child: icon,
            ),
            SizedBox(width: 6.w),
            Column(
              crossAxisAlignment: .start,
              mainAxisAlignment: .center,
              children: [
                Text(label, style: ts16CFFFW400),

                Text(label2, style: ts16CFFFW700),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
