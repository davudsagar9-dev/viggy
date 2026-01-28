import 'package:flutter/material.dart';

class StaggeredItem extends StatelessWidget {
  final Widget child;
  final AnimationController controller;
  final double start;
  final double end;

  const StaggeredItem({
    super.key,
    required this.child,
    required this.controller,
    required this.start,
    required this.end,
  });

  @override
  Widget build(BuildContext context) {
    final animation = CurvedAnimation(
      parent: controller,
      curve: Interval(start, end, curve: Curves.fastOutSlowIn),
    );

    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.06),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  }
}
