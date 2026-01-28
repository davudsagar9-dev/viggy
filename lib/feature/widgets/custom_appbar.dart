import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/feature/cart/presentation/provider/cart_provider.dart';
import 'package:viggy/feature/cart/presentation/screens/cart_page.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class CustomAppBar extends ConsumerWidget {
  const CustomAppBar({
    super.key,
    required this.locationSelection,
    required this.locationController,
  });

  final bool locationSelection;

  final TextEditingController locationController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productCountState = ref.watch(totalProductCountProvider);
    return Row(
      children: [
        Icon(Icons.location_on, color: colorFFF),
        SizedBox(width: 5.w),
        !locationSelection
            ? GestureDetector(
                onTap: () {
                  locationController.clear();
                  ref.read(locationSelectionProvider.notifier).state = true;
                },
                child: Text("Location", style: ts16CFFFW400),
              )
            : Expanded(
                child: TextFormField(
                  style: ts16CFFFW400,
                  controller: locationController,
                  decoration: InputDecoration(
                    hintText: "Location",
                    hintStyle: ts16CFFFW400,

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
                    prefixIcon: GestureDetector(
                      onTap: () {
                        ref.read(locationSelectionProvider.notifier).state =
                            false;
                      },
                      child: Icon(Icons.search, color: Colors.white),
                    ),
                  ),
                ),
              ),
        SizedBox(width: 5.w),
        Text(locationController.text, style: ts16CFFFW700),
        Spacer(),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CartPage()),
            );
          },
          child: Stack(
            children: [
              CircleAvatar(
                radius: 30.r,
                backgroundColor: color2A2A2A,
                child: Icon(Icons.shopping_bag, color: colorFFF),
              ),
              productCountState != 0
                  ? Positioned(
                      right: 0.w,
                      child: CircleAvatar(
                        radius: 12.r,
                        backgroundColor: Colors.amber,
                        child: Text(productCountState.toString()),
                      ),
                    )
                  : SizedBox.shrink(),
            ],
          ),
        ),
      ],
    );
  }
}
