import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:viggy/feature/order/presentation/model/order_model.dart';
import 'package:viggy/feature/order/presentation/notifier/order_notifier.dart';

final orderProvider = StateNotifierProvider<OrderNotifier, List<OrderModel>>((
  ref,
) {
  return OrderNotifier();
});
