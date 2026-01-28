import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/utils/app_text_style.dart';

class HeaderCard extends StatelessWidget {
  final String url;
  const HeaderCard({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180.h,
      width: 400.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25.r),

        image: DecorationImage(image: NetworkImage(url), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 10.w,
            top: 105.h,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25.r),
                ),
                elevation: 4,
              ),
              onPressed: () {},
              child: Text("Book Now", style: ts16C000W700),
            ),
          ),
        ],
      ),
    );
  }
}
