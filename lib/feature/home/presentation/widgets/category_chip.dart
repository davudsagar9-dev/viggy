import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class CategoryChip extends StatelessWidget {
  final String label;
  final String url;
  final bool isActive;
  final bool isVeg;
  const CategoryChip({
    super.key,
    required this.label,
    required this.url,
    required this.isActive,
    required this.isVeg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      decoration: BoxDecoration(
        color: Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(25.r),
        border: Border.all(
          width: isActive ? 2.w : 0,
          color: isActive ? colorFFBFOO : Colors.transparent,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(right: 10.w),
        child: Row(
          children: [
            CircleAvatar(radius: 25.r, backgroundImage: NetworkImage(url)),
            SizedBox(width: 5.w),
            Text(label, style: ts16CFFFW600),
            SizedBox(width: 5.w),
            Container(
              // width: 20.w,
              height: 30.h,
              decoration: BoxDecoration(
                border: Border.all(width: 1.w, color: colorFFF),
              ),
              child: Center(
                child: Icon(
                  Icons.circle,
                  color: isVeg ? Colors.green : Colors.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
