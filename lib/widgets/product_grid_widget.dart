import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/product_grid_component.dart';
import '../models/product.dart';
import '../models/cart_item.dart';
import '../blocs/cart/cart_bloc.dart';
import '../blocs/cart/cart_state.dart';
import '../blocs/cart/cart_event.dart';

/// Widget that renders a product grid component
/// Displays products in a grid layout with cart functionality
class ProductGridWidget extends StatelessWidget {
  final ProductGridComponent component;

  const ProductGridWidget({super.key, required this.component});

  @override
  Widget build(BuildContext context) {
    if (component.products.isEmpty) {
      return Container(
        padding: EdgeInsets.all(component.padding ?? 16),
        child: Center(
          child: Text(
            'No products available',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ),
      );
    }

    Widget grid = GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.7,
      ),
      itemCount: component.products.length,
      itemBuilder: (context, index) {
        return _ProductCard(product: component.products[index]);
      },
    );

    if (component.padding != null && component.padding! > 0) {
      return Padding(padding: EdgeInsets.all(component.padding!), child: grid);
    }

    return grid;
  }
}

class _ProductCard extends StatelessWidget {
  final Product product;

  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Product Image
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: CachedNetworkImage(
                imageUrl: product.image,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Colors.grey[200],
                  child: Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey[300],
                  child: Icon(
                    Icons.broken_image_outlined,
                    size: 32,
                    color: Colors.grey[600],
                  ),
                ),
              ),
            ),
          ),
          // Product Details
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Product Name
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  // Product Details
                  Expanded(
                    child: Text(
                      product.details,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[600],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Price and Cart Button Row
                  BlocBuilder<CartBloc, CartState>(
                    builder: (context, cartState) {
                      final cartItems = cartState is CartLoaded ? cartState.items : <CartItem>[];
                      final productInCart = cartItems.firstWhere(
                        (item) => item.name == product.name,
                        orElse: () => CartItem(name: '', count: 0),
                      );
                      final productCount = productInCart.name == product.name ? productInCart.count : 0;
                      final hasProductInCart = productCount >= 1;

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Price
                          Flexible(
                            child: Text(
                              '\$${product.price.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                          ),
                          // Minus Button and Cart Icon Row
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Minus Button (only show if product is in cart)
                              if (hasProductInCart)
                                IconButton(
                                  onPressed: () {
                                    context.read<CartBloc>().add(
                                      DecreaseCartItemCount(product.name),
                                    );
                                  },
                                  icon: Icon(
                                    Icons.remove_circle_outline,
                                    size: 18,
                                    color: Colors.grey[700],
                                  ),
                                  style: IconButton.styleFrom(
                                    padding: const EdgeInsets.all(4),
                                    minimumSize: const Size(32, 32),
                                  ),
                                  tooltip: 'Decrease',
                                ),
                              // Cart Icon with Badge
                              Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      context.read<CartBloc>().add(AddToCart(product));
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('${product.name} added to cart'),
                                          duration: const Duration(seconds: 1),
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                    },
                                    icon: Icon(
                                      Icons.shopping_cart,
                                      size: 20,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    style: IconButton.styleFrom(
                                      backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                                      padding: const EdgeInsets.all(8),
                                      minimumSize: const Size(40, 40),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    tooltip: hasProductInCart ? 'Add More' : 'Add to Cart',
                                  ),
                                  if (hasProductInCart)
                                    Positioned(
                                      right: 4,
                                      top: 4,
                                      child: Container(
                                        padding: const EdgeInsets.all(3),
                                        decoration: BoxDecoration(
                                          color: Theme.of(context).primaryColor,
                                          shape: BoxShape.circle,
                                        ),
                                        constraints: const BoxConstraints(
                                          minWidth: 16,
                                          minHeight: 16,
                                        ),
                                        child: Center(
                                          child: Text(
                                            productCount > 99 ? '99+' : productCount.toString(),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 9,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

