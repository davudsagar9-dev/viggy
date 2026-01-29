import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:viggy/feature/cart/presentation/provider/cart_provider.dart';
import 'package:viggy/feature/cart/presentation/widgets/cart_item.dart';
import 'package:viggy/feature/cart/presentation/widgets/checkout_bottom_sheet.dart';
import 'package:viggy/feature/home/presentation/widgets/glass_button.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final productAmountState = ref.watch(totalProductAmountProvider);

    return Scaffold(
      backgroundColor: color000,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SizedBox(height: 50.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GlassButton(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                Text("Cart", style: ts20CFFFW700),
                GlassButton(
                  onTap: () {},
                  icon: Icon(Icons.more_vert, color: Colors.white, size: 20),
                ),
              ],
            ),
            SizedBox(height: 30.h),
            Expanded(
              child: cart.isEmpty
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
                          Text("Your cart is empty", style: ts21CFFFW700),
                          SizedBox(height: 8.h),
                          Text("Add items to get started", style: ts16CFFFW400),
                        ],
                      ),
                    )
                  : ListView.separated(
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        final entry = cart.entries.elementAt(index);
                        // final restaurant = restaurantData[index];
                        return CartItemCard(
                          item: entry.value,
                          productId: entry.key,
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(height: 20.h);
                      },
                      itemCount: cart.length,
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: cart.isEmpty
          ? SizedBox.shrink()
          : Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: ElevatedButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) {
                      return CheckoutBottomSheet(
                        productAmountState: productAmountState,
                        cart: cart,
                      );
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorFFC107,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25.r),
                  ),
                  elevation: 4,
                ),
                child: Text("Checkout", style: ts18C000W700),
              ),
            ),
    );
  }
}
