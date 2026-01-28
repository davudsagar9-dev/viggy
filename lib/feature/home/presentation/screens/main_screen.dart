import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:viggy/feature/order/presentation/pages/order_page.dart';
import 'package:viggy/feature/profile/presentation/screen/profile_page.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/feature/widgets/custom_bottomnav_bar.dart';
import 'home_page.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});
  final List<Widget> _pages = const [HomePage(), OrdersPage(), ProfilePage()];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndexProvider = ref.watch(bottomNavIndexProvider);
    final currentIndexNotifier = ref.read(bottomNavIndexProvider.notifier);
    return Scaffold(
      backgroundColor: Colors.black,
      body: _pages[currentIndexProvider],
      bottomNavigationBar: SafeArea(
        child: CustomBottomNav(
          currentIndex: currentIndexProvider,
          onTap: (index) {
            currentIndexNotifier.state = index;
          },
        ),
      ),
    );
  }
}
