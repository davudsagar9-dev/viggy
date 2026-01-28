class CartItem {
  final String name;
  final String image;
  final int price;
  final int quantity;
  final String rating;
  final String owner;

  const CartItem({
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
    required this.rating,
    required this.owner,
  });

  CartItem copyWith({
    String? name,
    String? image,
    int? price,
    int? quantity,
    String? rating,
    String? owner,
  }) {
    return CartItem(
      name: name ?? this.name,
      image: image ?? this.image,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      rating: rating ?? this.rating,
      owner: owner ?? this.owner,
    );
  }
}
