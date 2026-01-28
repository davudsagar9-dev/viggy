import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

class SearchField extends ConsumerWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Timer? _debounce;
    return TextFormField(
      onChanged: (value) {
        _debounce?.cancel();
        _debounce = Timer(const Duration(milliseconds: 300), () {
          ref.read(searchQueryProvider.notifier).state = value.trim();
        });
      },
      style: ts16CFFFW400,
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        hintText: "Search",
        hintStyle: ts16CFFFW400,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30.r)),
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
        prefixIcon: Icon(Icons.search, color: Colors.white),
        suffixIcon: Builder(
          builder: (context) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10.w),
              child: GestureDetector(
                onTap: () {
                  Scaffold.of(context).openDrawer();
                },
                child: Container(
                  width: 100.w,
                  height: 30,
                  decoration: BoxDecoration(
                    color: color2A2A2A,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(width: 0.5.w, color: colorFFF),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 10.w),
                      Text("Filter", style: ts16CFFFW700),
                      Spacer(),
                      CircleAvatar(
                        radius: 18.r,
                        backgroundColor: colorFFF,
                        child: Icon(Icons.sort, color: color000),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
