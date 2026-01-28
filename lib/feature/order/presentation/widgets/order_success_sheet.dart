import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:viggy/feature/home/presentation/screens/main_screen.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class OrderSuccessSheet extends ConsumerWidget {
  const OrderSuccessSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: color000,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/lottie/Delivery.json',
              width: 220.w,
              height: 220.h,
              repeat: true,
            ),
            SizedBox(height: 20.h),
            Text("Order Placed!", style: ts20CFFFW700),
            SizedBox(height: 10.h),
            Text("Your food is on the way 🚀", style: ts16CFFFW700),
            SizedBox(height: 40.h),
            ElevatedButton(
              onPressed: () {
                ref.read(searchQueryProvider.notifier).state = "";
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MainScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: colorFFC107,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25.r),
                ),
              ),
              child: Text("Go to Home", style: ts18C000W700),
            ),
          ],
        ),
      ),
    );
  }
}
