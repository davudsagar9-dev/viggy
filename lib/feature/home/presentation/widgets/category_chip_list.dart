import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/feature/home/presentation/widgets/category_chip.dart';
import 'package:viggy/utils/app_data.dart';

class CategoryChipList extends ConsumerWidget {
  const CategoryChipList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoryIndex = ref.watch(categoryProvider);
    return SizedBox(
      height: 50.h,
      child: ListView.separated(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: categoryChipData.length,
        itemBuilder: (context, index) {
          final category = categoryChipData[index];
          final type = category['type'];
          return GestureDetector(
            onTap: () {
              ref.read(categoryProvider.notifier).state = index;
              switch (index) {
                case 0:
                  ref.read(filterProvider.notifier).state = -1;
                  break;

                case 1:
                  ref.read(filterProvider.notifier).state = filterData
                      .indexWhere((e) => e['label'] == 'Veg');
                  break;

                case 2:
                  ref.read(filterProvider.notifier).state = filterData
                      .indexWhere((e) => e['label'] == 'Non Veg');
                  break;

                case 3:
                  ref.read(filterProvider.notifier).state = filterData
                      .indexWhere((e) => e['label'] == 'Dessert');
                  break;

                default:
                  ref.read(filterProvider.notifier).state = -1;
              }
            },
            child: CategoryChip(
              label: category['label']!,
              url: category['url']!,
              isActive: categoryIndex == index,
              isVeg: type == 'veg',
            ),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return SizedBox(width: 10.w);
        },
      ),
    );
  }
}
