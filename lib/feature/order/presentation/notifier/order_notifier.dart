import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:viggy/feature/cart/presentation/model/cart_item_model.dart';
import 'package:viggy/feature/order/presentation/model/order_model.dart';

class OrderNotifier extends StateNotifier<List<OrderModel>> {
  OrderNotifier() : super([]) {
    _loadOrders();
  }

  final _box = Hive.box<OrderModel>('orderBox');
  void _loadOrders() {
    state = _box.values.toList();
  }

  void addOrdersFromCart(Map<int, CartItem> cart) {
    final orders = cart.values
        .map(
          (e) => OrderModel(
            name: e.name,
            image: e.image,
            price: e.price,
            quantity: e.quantity,
            rating: e.rating,
            owner: e.owner,
          ),
        )
        .toList();

    for (final order in orders) {
      _box.add(order);
    }

    state = [...state, ...orders];
  }

  void clearOrders() {
    _box.clear();
    state = [];
  }
}
