import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/feature/home/presentation/widgets/filter_chip.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_data.dart';
import 'package:viggy/utils/app_text_style.dart';

class CustomDrawer extends ConsumerWidget {
  const CustomDrawer({super.key, required this.selectedFilter});

  final int selectedFilter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Drawer(
      backgroundColor: color2A2A2A,
      child: SafeArea(
        child: SizedBox(
          height: 0.5.sh,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                Text("Filters", style: ts20CFFFW700),
                SizedBox(height: 10.h),
                Expanded(
                  child: ListView.separated(
                    separatorBuilder: (context, index) {
                      return SizedBox(height: 20.h);
                    },
                    padding: EdgeInsets.zero,
                    itemCount: filterData.length,
                    itemBuilder: (context, index) {
                      final filter = filterData[index];
                      return GestureDetector(
                        onTap: () {
                          ref.read(filterProvider.notifier).state = index;

                          if (index >= 3) {
                            ref.read(categoryProvider.notifier).state = 0;
                          } else {
                            ref.read(categoryProvider.notifier).state =
                                index + 1;
                          }

                          Navigator.pop(context);
                        },
                        child: FilterChip1(
                          isActive: selectedFilter == index,
                          label: filter['label'],
                          icon: filter['icon'],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
