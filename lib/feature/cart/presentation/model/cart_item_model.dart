import 'package:hive/hive.dart';

part 'cart_item_model.g.dart';

@HiveType(typeId: 1)
class CartItem {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String image;

  @HiveField(2)
  final int price;

  @HiveField(3)
  final int quantity;

  @HiveField(4)
  final String rating;

  @HiveField(5)
  final String owner;

  const CartItem({
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
    required this.rating,
    required this.owner,
  });

  CartItem copyWith({int? quantity}) {
    return CartItem(
      name: name,
      image: image,
      price: price,
      quantity: quantity ?? this.quantity,
      rating: rating,
      owner: owner,
    );
  }

  factory CartItem.fromRestaurant(Map<String, dynamic> restaurant) {
    return CartItem(
      name: restaurant["label"],
      image: restaurant["url"],
      price: int.parse(restaurant["price"]),
      quantity: 1,
      rating: restaurant["rating"],
      owner: restaurant["owner"],
    );
  }
}
