import 'package:hive/hive.dart';
part 'order_model.g.dart';

@HiveType(typeId: 2)
class OrderModel {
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

  const OrderModel({
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
    required this.rating,
    required this.owner,
  });

  OrderModel copyWith({int? quantity}) {
    return OrderModel(
      name: name,
      image: image,
      price: price,
      quantity: quantity ?? this.quantity,
      rating: rating,
      owner: owner,
    );
  }
}
