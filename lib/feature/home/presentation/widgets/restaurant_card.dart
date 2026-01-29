import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/feature/detail/presentation/pages/detail_page.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class RestaurantCard extends StatelessWidget {
  final String label;
  final String url;
  final String rating;
  final String like;
  final String owner;
  final String time;
  final VoidCallback onTap;
  final bool favourite;
  final int index;
  final Map<String, dynamic> restaurant;

  const RestaurantCard({
    super.key,
    required this.label,
    required this.url,
    required this.rating,
    required this.like,
    required this.owner,
    required this.time,
    required this.onTap,
    required this.favourite,
    required this.restaurant,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                DetailPage(restaurant: restaurant, isfavourite: favourite),
          ),
        );
      },
      child: Container(
        height: 250,
        width: 330,
        decoration: BoxDecoration(
          image: DecorationImage(image: NetworkImage(url), fit: BoxFit.cover),
          borderRadius: BorderRadius.circular(25.r),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 20.w,
              top: 20.h,
              child: Container(
                height: 40.h,
                width: 100.w,
                decoration: BoxDecoration(
                  color: Color(0xFF2A2A2A),
                  borderRadius: BorderRadius.circular(25.r),
                ),
                child: Center(
                  child: GestureDetector(
                    child: Text("$rating ($like)", style: ts16CFFFW400),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 20.w,
              top: 20.h,
              child: GestureDetector(
                onTap: onTap,
                child: CircleAvatar(
                  radius: 25.r,
                  backgroundColor: Color(0xFF2A2A2A),
                  child: Icon(
                    Icons.favorite,
                    color: favourite ? Colors.red : colorFFF,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 5.h,
              left: 10.w,
              right: 10.w,
              child: Container(
                width: 330.w,
                height: 70.h,
                decoration: BoxDecoration(
                  color: Color(0xFF2A2A2A),
                  borderRadius: BorderRadius.circular(25.r),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 5.h,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(label, style: ts20CFFFW700),
                          SizedBox(height: 5.h),
                          Row(
                            children: [
                              Icon(Icons.timer, color: colorFFF),
                              SizedBox(width: 5.w),
                              Text(
                                "$time min  . $owner",
                                style: ts16CFFFW400,
                                maxLines: 1,
                                overflow: TextOverflow.clip,
                              ),
                            ],
                          ),
                        ],
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onHorizontalDragStart: (_) {},
                        onTap: onTap,
                        child: Padding(
                          padding: EdgeInsets.all(6.r),
                          child: CircleAvatar(
                            radius: 24.r,
                            backgroundColor: Colors.white,
                            child: Icon(
                              Icons.arrow_outward,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
