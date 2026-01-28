import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/feature/home/presentation/widgets/custom_drawer.dart';
import 'package:viggy/feature/home/presentation/widgets/glass_button.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';
import 'package:viggy/feature/home/presentation/widgets/restaurant_grid_widget.dart';
import 'package:viggy/feature/home/presentation/widgets/search_field.dart';

class SeeAllPage extends ConsumerWidget {
  const SeeAllPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedFilter = ref.watch(filterProvider);
    return Scaffold(
      drawer: CustomDrawer(ref: ref, selectedFilter: selectedFilter),
      backgroundColor: color000,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Column(
          children: [
            SizedBox(height: 50.h),

            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                GlassButton(
                  onTap: () {
                    Navigator.pop(context);
                    ref.read(filterProvider.notifier).state = -1;
                  },
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                Text("Find Your Next Meal", style: ts20CFFFW700),

                GlassButton(
                  onTap: () {},
                  icon: Icon(Icons.more_vert, color: Colors.white, size: 20),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            SearchField(),
            SizedBox(height: 20.h),
            Expanded(child: RestaurantGridWidget()),
          ],
        ),
      ),
    );
  }
}
