import 'package:flutter/material.dart';
import 'package:viggy/feature/home/presentation/widgets/header_card.dart';
import 'package:viggy/utils/app_data.dart';

class HeaderAnimation extends StatelessWidget {
  const HeaderAnimation({super.key, required PageController pageController})
    : _pageController = pageController;

  final PageController _pageController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: PageView.builder(
        controller: _pageController,
        itemCount: headerImages.length,
        itemBuilder: (context, index) {
          return HeaderCard(url: headerImages[index]);
        },
      ),
    );
  }
}
