import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:viggy/feature/home/presentation/widgets/glass_button.dart';
import 'package:viggy/feature/home/presentation/widgets/past_ordered_item.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/feature/order/presentation/provider/order_provider.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class OrdersPage extends ConsumerWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(orderProvider);

    return Scaffold(
      backgroundColor: color000,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SizedBox(height: 50.h),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                GlassButton(
                  onTap: () {
                    ref.read(bottomNavIndexProvider.notifier).state = 0;
                  },
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                Text("Past Orders", style: ts20CFFFW700),
                GlassButton(
                  onTap: () {},
                  icon: Icon(Icons.more_vert, color: Colors.white, size: 20),
                ),
              ],
            ),
            SizedBox(height: 30.h),
            Expanded(
              child: orders.isEmpty
                  ? Center(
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
                          SizedBox(height: 16.h),
                          Text("No orders found", style: ts21CFFFW700),
                          SizedBox(height: 8.h),
                          Text(
                            "Place your first order to get started",
                            style: ts16CFFFW400,
                          ),
                        ],
                      ),
                    )
                  : ListView.separated(
                      padding: EdgeInsets.zero,
                      itemCount: orders.length,
                      itemBuilder: (context, index) {
                        final order = orders[index];

                        return PastOrderedItem(order: order);
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(height: 10.h);
                      },
                    ),
            ),
            SizedBox(height: 10.h),
          ],
        ),
      ),
    );
  }
}
