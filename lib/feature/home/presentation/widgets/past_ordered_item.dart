import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/feature/home/presentation/model/order_item_model.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class PastOrderedItem extends StatelessWidget {
  const PastOrderedItem({super.key, required this.order});

  final OrderItemModel order;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: .start,
      children: [
        Container(
          width: 140.w,
          height: 150.h,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(order.image),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(20.r),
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
                      order.name,
                      style: ts21CFFFW700,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      order.owner,
                      style: ts16CFFFW400,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                Text(
                  "\$${order.price * order.quantity}",
                  style: ts20CFFC107W700,
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 150.h,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star, color: colorFFC107),
                  SizedBox(width: 5.w),
                  Text(order.rating, style: ts16CFFFW400),
                ],
              ),

              Container(
                height: 30,
                decoration: BoxDecoration(
                  color: color2A2A2A,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 5.h,
                    horizontal: 10.w,
                  ),
                  child: Row(
                    children: [
                      Text("Delivered", style: ts12CFFFW700),
                      SizedBox(width: 6.w),
                      Container(
                        width: 15.r,
                        height: 15.r,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.check, size: 12.r, color: colorFFF),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
