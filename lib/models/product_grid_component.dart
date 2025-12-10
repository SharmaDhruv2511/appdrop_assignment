import 'component_base.dart';
import 'product.dart';

/// Model for product grid component
/// Displays products in a grid layout with cart functionality
class ProductGridComponent extends ComponentBase {
  final List<Product> products;

  ProductGridComponent({
    required this.products,
    super.padding,
  }) : super(type: 'product_grid');

  factory ProductGridComponent.fromJson(Map<String, dynamic> json) {
    final productsList = json['products'] as List<dynamic>? ?? [];
    
    final products = productsList
        .map((productJson) {
          if (productJson is Map<String, dynamic>) {
            return Product.fromJson(productJson);
          }
          return null;
        })
        .whereType<Product>()
        .toList();

    return ProductGridComponent(
      products: products,
      padding: (json['padding'] as num?)?.toDouble(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'products': products.map((p) => p.toJson()).toList(),
      if (padding != null) 'padding': padding,
    };
  }
}

