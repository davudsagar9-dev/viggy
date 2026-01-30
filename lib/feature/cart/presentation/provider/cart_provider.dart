import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:viggy/feature/cart/presentation/model/cart_item_model.dart';
import 'package:viggy/feature/cart/presentation/notifier/cart_notifier.dart';

final cartProvider = StateNotifierProvider<CartNotifier, Map<int, CartItem>>(
  (ref) => CartNotifier(),
);

final totalProductCountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.values.fold(0, (sum, item) => sum + item.quantity);
});

final totalProductAmountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.values.fold(0, (sum, item) => sum + item.price * item.quantity);
});
