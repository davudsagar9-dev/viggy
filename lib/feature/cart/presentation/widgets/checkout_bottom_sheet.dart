import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:slide_to_act/slide_to_act.dart';
import 'package:viggy/feature/cart/presentation/provider/cart_provider.dart';
import 'package:viggy/feature/home/presentation/model/cart_item_model.dart';
import 'package:viggy/feature/home/presentation/model/order_item_model.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/feature/order/presentation/widgets/order_success_sheet.dart';
import 'package:viggy/feature/home/presentation/widgets/dashed_divider.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class CheckoutBottomSheet extends ConsumerWidget {
  const CheckoutBottomSheet({
    super.key,
    required this.productAmountState,
    required this.cart,
  });

  final int productAmountState;
  final Map<int, CartItem> cart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: 1.sw,
      height: 400.h,
      decoration: BoxDecoration(
        color: color2A2A2A,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SizedBox(height: 30.h),
            TextFormField(
              style: ts16CFFFW400,
              decoration: InputDecoration(
                hintText: "Enter your voucher code",
                hintStyle: ts16CFFFW400,
                filled: true,
                fillColor: color000,
                prefixIcon: Icon(
                  Icons.confirmation_number,
                  color: Colors.white,
                  size: 24,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.r),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.r),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.r),
                  borderSide: BorderSide(color: Colors.white),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.r),
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 30.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Subtotal:", style: ts20CFFFW700),
                Text("\$$productAmountState", style: ts20CFFFW700),
              ],
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Delivery Fee:", style: ts20CFFFW700),
                Text("\$2", style: ts20CFFFW700),
              ],
            ),
            SizedBox(height: 20.h),
            DashedDivider(),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total Amount:", style: ts20CFFFW700),
                Text("\$${productAmountState + 2}", style: ts20CFFFW700),
              ],
            ),
            SizedBox(height: 20.h),
            SlideAction(
              height: 70.h,
              borderRadius: 30.r,
              elevation: 0,
              outerColor: color000,
              innerColor: colorFFC107,
              text: "Slide to payment",
              textStyle: ts20CFFC107W700,
              sliderButtonIcon: Icon(Icons.arrow_forward_ios, color: color000),
              onSubmit: () async {
                await Future.delayed(const Duration(seconds: 2));
                final orderedItems = cart.values
                    .map(
                      (e) => OrderItemModel(
                        name: e.name,
                        image: e.image,
                        price: e.price,
                        quantity: e.quantity,
                        rating: e.rating,
                        owner: e.owner,
                      ),
                    )
                    .toList();
                ref.read(orderProvider.notifier).update((state) {
                  return [...state, ...orderedItems];
                });
                ref.read(cartProvider.notifier).state = {};

                // 2️⃣ Close checkout sheet
                // ignore: use_build_context_synchronously
                Navigator.pop(context);
                Navigator.push(
                  // ignore: use_build_context_synchronously
                  context,
                  PageRouteBuilder(
                    transitionDuration: const Duration(milliseconds: 400),
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        const OrderSuccessSheet(),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          return FadeTransition(
                            opacity: animation,
                            child: child,
                          );
                        },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
