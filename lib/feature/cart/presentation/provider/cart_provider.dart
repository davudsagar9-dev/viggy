import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:viggy/feature/home/presentation/model/cart_item_model.dart';

// final addToCartProvider = StateProvider.family<bool, int>((ref, index) => true);
final cartProvider = StateProvider<Map<int, CartItem>>((ref) => {});

final totalProductCountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.values.fold(0, (sum, item) => sum + item.quantity);
});

final totalProductAmountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.values.fold(0, (sum, item) => sum + item.price * item.quantity);
});
