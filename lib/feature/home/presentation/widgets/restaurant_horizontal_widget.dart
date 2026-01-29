import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/feature/home/presentation/widgets/restaurant_card.dart';

class RestaurantHorizontalWidget extends ConsumerWidget {
  const RestaurantHorizontalWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredRestaurants = ref.watch(filteredRestaurantProvider);

    return SizedBox(
      height: 250.h,
      child: ListView.separated(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          final restaurant = filteredRestaurants[index];
          final productId = restaurant["id"]!;

          final isFavourite = ref.watch(favouriteProvider(productId));
          return RestaurantCard(
            index: index,
            restaurant: restaurant,
            label: restaurant["label"]!,
            url: restaurant["url"]!,
            rating: restaurant["rating"]!,
            like: restaurant["like"]!,
            owner: restaurant["owner"]!,
            time: restaurant["time"]!,
            onTap: () {
              log("hello");
              ref.read(favouriteProvider(productId).notifier).state =
                  !isFavourite;
            },
            favourite: isFavourite,
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(width: 10.w);
        },
        itemCount: filteredRestaurants.length,
      ),
    );
  }
}
