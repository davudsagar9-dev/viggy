import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:viggy/feature/cart/presentation/model/cart_item_model.dart';

class CartNotifier extends StateNotifier<Map<int, CartItem>> {
  CartNotifier() : super({}) {
    _loadCartFromHive();
  }

  final _box = Hive.box<CartItem>("cartBox");

  void _loadCartFromHive() {
    final Map<int, CartItem> loadedCart = {};
    for (final int key in _box.keys) {
      loadedCart[key] = _box.get(key)!;
    }
    state = loadedCart;
  }

  void addProduct(int productId, CartItem item) {
    _box.put(productId, item);
    state = {...state, productId: item};
  }

  void incrementProductQuantinty(int productId) {
    final item = state[productId]!;
    final updated = item.copyWith(quantity: item.quantity + 1);
    _box.put(productId, updated);
    state = {...state, productId: updated};
  }

  void decementProductQuantity(int productId) {
    final item = state[productId]!;
    if (item.quantity > 1) {
      final updated = item.copyWith(quantity: item.quantity - 1);
      _box.put(productId, updated);
      state = {...state, productId: updated};
    } else {
      _box.delete(productId);
      final newState = {...state}..remove(productId);
      state = newState;
    }
  }

  void clear() {
    _box.clear();
    state = {};
  }
}
