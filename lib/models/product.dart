/// Model representing a single product
class Product {
  final String name;
  final String details;
  final String image;
  final double price;

  Product({
    required this.name,
    required this.details,
    required this.image,
    required this.price,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'] as String? ?? '',
      details: json['details'] as String? ?? '',
      image: json['image'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'details': details,
      'image': image,
      'price': price,
    };
  }
}

