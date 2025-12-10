/// Model representing an item in the cart
class CartItem {
  final String name;
  int count;

  CartItem({
    required this.name,
    this.count = 1,
  });

  CartItem copyWith({
    String? name,
    int? count,
  }) {
    return CartItem(
      name: name ?? this.name,
      count: count ?? this.count,
    );
  }

  @override
  String toString() => 'CartItem(name: $name, count: $count)';
}

