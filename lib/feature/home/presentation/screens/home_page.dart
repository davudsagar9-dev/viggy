import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:viggy/feature/home/presentation/widgets/custom_drawer.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/utils/app_data.dart';
import 'package:viggy/utils/app_text_style.dart';
import 'package:viggy/feature/home/presentation/widgets/category_chip_list.dart';
import 'package:viggy/feature/widgets/custom_appbar.dart';
import 'package:viggy/feature/home/presentation/widgets/header_animation_widget.dart';
import 'package:viggy/feature/home/presentation/widgets/restaurant_grid_widget.dart';
import 'package:viggy/feature/home/presentation/widgets/restaurant_horizontal_widget.dart';
import 'package:viggy/feature/home/presentation/widgets/search_field.dart';
import 'package:viggy/feature/home/presentation/widgets/section_header.dart';
import 'package:viggy/feature/home/presentation/widgets/staggered_item.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  final PageController _pageController = PageController();
  int _currentIndex = 0;
  // ignore: unused_field
  Timer? _timer;
  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();

    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (!_pageController.hasClients) return;
      _currentIndex = (_currentIndex + 1) % headerImages.length;
      _pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 1200),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pageController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locationSelection = ref.watch(locationSelectionProvider);
    final locationController = ref.watch(locationProvider);
    final isSearching = ref.watch(isSearchingProvider);
    final restaurants = ref.watch(filteredRestaurantProvider);
    final selectedFilter = ref.watch(filterProvider);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        drawer: CustomDrawer(ref: ref, selectedFilter: selectedFilter),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: StaggeredItem(
                controller: _animationController,
                start: 0.0,
                end: 0.18,
                child: CustomAppBar(
                  locationSelection: locationSelection,
                  locationController: locationController,
                ),
              ),
            ),

            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: StaggeredItem(
                controller: _animationController,
                start: 0.10,
                end: 0.30,
                child: const SearchField(),
              ),
            ),
            SizedBox(height: 20.h),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          if (isSearching)
                            /// ✅ SEARCH RESULT
                            restaurants.isEmpty
                                ? SizedBox(
                                    height: 0.5.sh,
                                    child: Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Transform.scale(
                                            scale: 2.5,
                                            child: Lottie.asset(
                                              'assets/lottie/Add to cart.json',
                                              repeat: true,
                                            ),
                                          ),
                                          SizedBox(height: 20.h),
                                          Text(
                                            "No results found",
                                            style: ts20CFFFW700,
                                          ),
                                          SizedBox(height: 12.h),
                                          Text(
                                            "Try a different keyword or clear filters",
                                            style: ts16CFFFW600,
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                : RestaurantGridWidget(isHomePage: true)
                          else ...[
                            /// ✅ NORMAL HOME CONTENT
                            StaggeredItem(
                              controller: _animationController,
                              start: 0.25,
                              end: 0.50,
                              child: HeaderAnimation(
                                pageController: _pageController,
                              ),
                            ),

                            SizedBox(height: 20.h),

                            const SectionHeader(label: "Categories"),
                            SizedBox(height: 20.h),
                            const CategoryChipList(),

                            SizedBox(height: 20.h),

                            const SectionHeader(label: "Picks For You"),
                            SizedBox(height: 20.h),
                            const RestaurantHorizontalWidget(),
                            SizedBox(height: 20.h),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
