import 'package:equatable/equatable.dart';
import '../../models/product.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}

class AddToCart extends CartEvent {
  final Product product;

  const AddToCart(this.product);

  @override
  List<Object> get props => [product];
}

class RemoveFromCart extends CartEvent {
  final String productName;

  const RemoveFromCart(this.productName);

  @override
  List<Object> get props => [productName];
}

class DecreaseCartItemCount extends CartEvent {
  final String productName;

  const DecreaseCartItemCount(this.productName);

  @override
  List<Object> get props => [productName];
}

class ClearCart extends CartEvent {
  const ClearCart();
}

