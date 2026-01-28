import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/feature/cart/presentation/provider/cart_provider.dart';
import 'package:viggy/feature/home/presentation/widgets/delivery_time_info.dart';
import 'package:viggy/feature/home/presentation/widgets/glass_button.dart';
import 'package:viggy/feature/home/presentation/model/cart_item_model.dart';
import 'package:viggy/feature/cart/presentation/screens/cart_page.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class DetailPage extends ConsumerStatefulWidget {
  final Map<String, dynamic> restaurant;
  final bool? isfavourite;

  const DetailPage({super.key, required this.restaurant, this.isfavourite});

  @override
  ConsumerState<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends ConsumerState<DetailPage> {
  @override
  Widget build(BuildContext context) {
    final int productId = widget.restaurant["id"];
    final cart = ref.watch(cartProvider);
    final cartItem = cart[productId];
    final int productCountState = cartItem?.quantity ?? 0;
    final bool isInCart = cart.containsKey(productId);

    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: 1.sw,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(widget.restaurant["url"]!),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: Row(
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
                Spacer(),
                GlassButton(
                  onTap: () {},
                  icon: Icon(
                    widget.isfavourite ?? false
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: widget.isfavourite ?? false
                        ? Colors.red
                        : Colors.white,
                    size: 20,
                  ),
                ),
                SizedBox(width: 10.w),
                GlassButton(
                  onTap: () {},
                  icon: Icon(Icons.ios_share, color: Colors.white, size: 20),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 0.h,
            child: Container(
              width: 1.sw,
              height: 500.h,
              decoration: BoxDecoration(
                color: color2A2A2A,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: .start,
                          children: [
                            SizedBox(height: 20.h),
                            Text(
                              widget.restaurant["label"]!,
                              style: ts20CFFFW700,
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              widget.restaurant["owner"]!,
                              style: ts16CFFFW400,
                            ),
                          ],
                        ),
                        Spacer(),
                        Icon(Icons.star, color: Colors.amber),
                        SizedBox(width: 10.w),
                        Text(widget.restaurant["rating"]!, style: ts16CFFFW400),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 30.r,
                          backgroundImage: NetworkImage(
                            widget.restaurant["chefImage"]!,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              widget.restaurant["chefName"]!,
                              style: ts16CFFFW700,
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              widget.restaurant["chefId"]!,
                              style: ts16CFFFW400,
                            ),
                          ],
                        ),
                        Spacer(),
                        CircleAvatar(
                          radius: 25.r,
                          backgroundColor: color000,
                          child: Icon(Icons.message, color: colorFFF),
                        ),
                        SizedBox(width: 10.w),
                        CircleAvatar(
                          radius: 25.r,
                          backgroundColor: color000,
                          child: Icon(Icons.call, color: colorFFF),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Text("Description", style: ts16CFFFW700),
                    SizedBox(height: 10.h),
                    Text(
                      widget.restaurant["description"]!,
                      style: ts16CFFFW400,
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        DeliveryTimeInfo(
                          label: 'Delivery Time',
                          icon: Icon(Icons.pedal_bike, color: colorFFF),
                          label2: "${widget.restaurant["time"]!} min",
                        ),
                        SizedBox(width: 5.w),
                        DeliveryTimeInfo(
                          label: 'Delivery Type',
                          icon: Icon(Icons.door_back_door, color: colorFFF),
                          label2: "Bike Delivery",
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Container(
                      height: 70.h,
                      width: 1.sw,
                      decoration: BoxDecoration(
                        color: color000,
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(left: 20.w, right: 5.w),
                        child: Row(
                          children: [
                            Text(
                              productCountState == 0
                                  ? "\$${widget.restaurant["price"]!}"
                                  : "\$${int.parse(widget.restaurant["price"]!) * productCountState}",
                              style: ts16CFFFW700,
                            ),
                            isInCart
                                ? SizedBox(width: 20.w)
                                : SizedBox.shrink(),
                            isInCart
                                ? Container(
                                    width: 130.w,
                                    height: 40.h,
                                    decoration: BoxDecoration(
                                      color: colorFFC107,
                                      borderRadius: BorderRadius.circular(30.r),
                                    ),
                                    child: GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => CartPage(),
                                          ),
                                        );
                                      },
                                      child: Center(
                                        child: Text(
                                          "Checkout",
                                          style: ts18C000W700,
                                        ),
                                      ),
                                    ),
                                  )
                                : SizedBox.shrink(),
                            Spacer(),
                            !isInCart
                                ? GestureDetector(
                                    onTap: () {
                                      ref.read(cartProvider.notifier).update((
                                        state,
                                      ) {
                                        final existing = state[productId];

                                        if (existing == null) {
                                          return {
                                            ...state,
                                            productId: CartItem(
                                              name: widget.restaurant["label"]!,
                                              image: widget.restaurant["url"]!,
                                              price: int.parse(
                                                widget.restaurant["price"]!,
                                              ),
                                              quantity: 1,
                                              rating:
                                                  widget.restaurant["rating"]!,
                                              owner:
                                                  widget.restaurant["owner"]!,
                                            ),
                                          };
                                        } else {
                                          return {
                                            ...state,
                                            productId: existing.copyWith(
                                              quantity: existing.quantity + 1,
                                            ),
                                          };
                                        }
                                      });
                                    },
                                    child: Container(
                                      height: 60.h,
                                      width: 200,
                                      decoration: BoxDecoration(
                                        color: Colors.amber,
                                        borderRadius: BorderRadius.circular(
                                          30.r,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Add to Cart",
                                          style: ts18C000W700,
                                        ),
                                      ),
                                    ),
                                  )
                                : Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          ref
                                              .read(cartProvider.notifier)
                                              .update((state) {
                                                final item = state[productId]!;
                                                return {
                                                  ...state,
                                                  productId: item.copyWith(
                                                    quantity: item.quantity + 1,
                                                  ),
                                                };
                                              });
                                        },
                                        child: CircleAvatar(
                                          radius: 20.r,
                                          backgroundColor: colorFFF,
                                          child: Center(
                                            child: Icon(
                                              Icons.add,
                                              color: color000,
                                              size: 20,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      Text(
                                        productCountState.toString(),
                                        style: ts16CFFFW700,
                                      ),
                                      SizedBox(width: 10.w),
                                      GestureDetector(
                                        onTap: () {
                                          ref
                                              .read(cartProvider.notifier)
                                              .update((state) {
                                                final item = state[productId]!;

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
                                          radius: 20.r,
                                          backgroundColor: color2A2A2A,
                                          child: Center(
                                            child: Icon(
                                              Icons.remove,
                                              color: colorFFF,
                                              size: 20,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
