import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/feature/detail/presentation/pages/detail_page.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class RestaurantGridWidget extends ConsumerWidget {
  final bool isHomePage;
  const RestaurantGridWidget({super.key, this.isHomePage = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final restaurants = ref.watch(filteredRestaurantProvider);

    return GridView.builder(
      padding: EdgeInsets.zero,
      physics: isHomePage
          ? NeverScrollableScrollPhysics()
          : AlwaysScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: restaurants.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.h,
        crossAxisSpacing: 12.w,
        childAspectRatio: 0.62,
      ),
      itemBuilder: (context, index) {
        final restaurant = restaurants[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailPage(restaurant: restaurant),
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              color: color2A2A2A,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 200.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20.r),
                      topLeft: Radius.circular(20.r),
                    ),
                    image: DecorationImage(
                      image: NetworkImage(restaurant["url"]!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.h),
                      Text(
                        restaurant["label"]!,
                        style: ts16CFFFW700,
                        maxLines: 1,
                      ),
                      Text("By ${restaurant["owner"]!}", style: ts12CFFFW700),
                      SizedBox(height: 10.h),
                      Row(
                        children: [
                          Text(
                            "\$${restaurant["price"]!}",
                            style: ts16CFFFW700,
                          ),
                          Spacer(),
                          Icon(Icons.star, color: Colors.amber),
                          SizedBox(width: 10.w),
                          Text(restaurant["rating"]!, style: ts16CFFFW400),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
