import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:viggy/feature/cart/presentation/model/cart_item_model.dart';
import 'package:viggy/feature/order/presentation/model/order_model.dart';
import 'package:viggy/feature/splash/splash_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(CartItemAdapter());
  Hive.registerAdapter(OrderModelAdapter());
  await Hive.openBox('users');
  await Hive.openBox('auth');
  await Hive.openBox<CartItem>('cartBox');
  await Hive.openBox<OrderModel>('orderBox');

  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: SplashPage(),
      ),
    );
  }
}
