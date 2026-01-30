import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:viggy/feature/cart/presentation/model/cart_item_model.dart';
import 'package:viggy/feature/order/presentation/model/order_model.dart';
import 'package:viggy/utils/app_data.dart';

final bottomNavIndexProvider = StateProvider<int>((ref) => 0);

final locationSelectionProvider = StateProvider<bool>((ref) => false);
final searchQueryProvider = StateProvider<String>((ref) => '');
final isSearchingProvider = Provider<bool>((ref) {
  final query = ref.watch(searchQueryProvider);
  return query.isNotEmpty;
});
final filterProvider = StateProvider<int>((ref) => -1);

// final orderProvider = StateProvider<List<OrderModel>>((ref) => []);

final categoryProvider = StateProvider<int>((ref) => 0);

final locationProvider = StateProvider.autoDispose<TextEditingController>((
  ref,
) {
  final controller = TextEditingController();
  ref.onDispose(controller.dispose);
  return controller;
});

final favouriteProvider = StateProvider.family<bool, int>(
  (ref, index) => false,
);

final filteredRestaurantProvider = Provider<List<Map<String, dynamic>>>((ref) {
  final selectedIndex = ref.watch(categoryProvider);
  final selectedType = categoryChipData[selectedIndex]['type']!;
  final query = ref.watch(searchQueryProvider).toLowerCase().trim();
  final selectedFilter = ref.watch(filterProvider);

  /// STEP 1: Category filter
  List<Map<String, dynamic>> filtered = selectedType == 'all'
      ? restaurantData
      : restaurantData.where((item) => item['item'] == selectedType).toList();

  /// STEP 2: Search filter
  if (query.isNotEmpty) {
    filtered = filtered.where((item) {
      final name = item['label']!.toLowerCase();
      final owner = item['owner']!.toLowerCase();
      return name.contains(query) || owner.contains(query);
    }).toList();
  }
  if (selectedFilter != -1) {
    final filterLabel = filterData[selectedFilter]['label'];

    switch (filterLabel) {
      case 'Veg':
        filtered = filtered.where((e) => e['item'] == 'veg').toList();
        break;

      case 'Non Veg':
        filtered = filtered.where((e) => e['item'] == 'nonVeg').toList();
        break;

      case 'Dessert':
        filtered = filtered.where((e) => e['item'] == 'dessert').toList();
        break;

      case 'Items below \$20':
        filtered = filtered.where((e) => int.parse(e['price']!) < 20).toList();
        break;

      case 'Protein rich':
        filtered = filtered.where((e) => e['isProtienRich'] == true).toList();
        break;

      case 'Top Rated':
        filtered = filtered
            .where((e) => double.parse(e['rating']!) >= 4.8)
            .toList();
        break;
    }
  }

  return filtered;
});
