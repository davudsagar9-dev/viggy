import 'package:flutter/material.dart';
import 'package:viggy/feature/home/presentation/screens/see_all_page.dart';

import 'package:viggy/utils/app_text_style.dart';

class SectionHeader extends StatelessWidget {
  final String label;
  const SectionHeader({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(label, style: ts16CFFFW700),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SeeAllPage()),
            );
          },
          child: Text("See all", style: ts16CFFFW400),
        ),
      ],
    );
  }
}
