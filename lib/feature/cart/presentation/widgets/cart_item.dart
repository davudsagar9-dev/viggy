import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/feature/cart/presentation/provider/cart_provider.dart';
import 'package:viggy/feature/home/presentation/model/cart_item_model.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class CartItemCard extends ConsumerWidget {
  final int productId;

  final CartItem item;
  const CartItemCard({super.key, required this.item, required this.productId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final productCountState = cart[productId]?.quantity ?? 0;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 140.w,
          height: 150.h,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(item.image),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(width: 1.w),
            color: colorFFF,
          ),
        ),
        SizedBox(width: 5.w),
        Flexible(
          flex: 2,
          fit: FlexFit.tight,
          child: SizedBox(
            height: 150.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: ts21CFFFW700,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      item.owner,
                      style: ts16CFFFW400,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                Text("\$${item.price * item.quantity}", style: ts20CFFC107W700),
              ],
            ),
          ),
        ),

        SizedBox(
          height: 153.h,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star, color: colorFFC107),
                  SizedBox(width: 5.w),
                  Text(item.rating, style: ts16CFFFW400),
                ],
              ),

              Container(
                height: 40.h,
                width: 80.h,
                decoration: BoxDecoration(
                  color: color2A2A2A,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    GestureDetector(
                      onTap: () {
                        ref.read(cartProvider.notifier).update((state) {
                          if (item.quantity <= 1) {
                            final newState = {...state};
                            newState.remove(productId);
                            return newState;
                          }

                          return {
                            ...state,
                            productId: item.copyWith(
                              quantity: item.quantity - 1,
                            ),
                          };
                        });
                      },
                      child: CircleAvatar(
                        radius: 10.r,
                        backgroundColor: color000,
                        child: Center(
                          child: Icon(Icons.remove, color: colorFFF, size: 20),
                        ),
                      ),
                    ),
                    Text(productCountState.toString(), style: ts16CFFFW700),
                    GestureDetector(
                      onTap: () {
                        ref.read(cartProvider.notifier).update((state) {
                          return {
                            ...state,
                            productId: item.copyWith(
                              quantity: item.quantity + 1,
                            ),
                          };
                        });
                      },
                      child: CircleAvatar(
                        radius: 10.r,
                        backgroundColor: colorFFF,
                        child: Center(
                          child: Icon(Icons.add, color: color000, size: 20),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
