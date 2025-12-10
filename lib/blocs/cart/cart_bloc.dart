import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_event.dart';
import 'cart_state.dart';
import '../../models/cart_item.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartInitial()) {
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<DecreaseCartItemCount>(_onDecreaseCartItemCount);
    on<ClearCart>(_onClearCart);
  }

  void _onAddToCart(AddToCart event, Emitter<CartState> emit) {
    final currentItems = state is CartLoaded 
        ? List<CartItem>.from((state as CartLoaded).items)
        : <CartItem>[];

    // Check if product already exists in cart
    final existingIndex = currentItems.indexWhere(
      (item) => item.name == event.product.name,
    );

    if (existingIndex >= 0) {
      // Increment count if product already exists
      currentItems[existingIndex] = currentItems[existingIndex].copyWith(
        count: currentItems[existingIndex].count + 1,
      );
    } else {
      // Add new product to cart
      currentItems.add(CartItem(name: event.product.name, count: 1));
    }

    // Print cart items to logs
    log('Cart Items:');
    for (var item in currentItems) {
      log('  - ${item.name}: ${item.count}');
    }

    emit(CartLoaded(currentItems));
  }

  void _onRemoveFromCart(RemoveFromCart event, Emitter<CartState> emit) {
    final currentItems = state is CartLoaded 
        ? List<CartItem>.from((state as CartLoaded).items)
        : <CartItem>[];

    currentItems.removeWhere((item) => item.name == event.productName);
    
    // Print cart items to logs
    log('Cart Items (after removal):');
    for (var item in currentItems) {
      log('  - ${item.name}: ${item.count}');
    }
    
    emit(CartLoaded(currentItems));
  }

  void _onDecreaseCartItemCount(DecreaseCartItemCount event, Emitter<CartState> emit) {
    final currentItems = state is CartLoaded 
        ? List<CartItem>.from((state as CartLoaded).items)
        : <CartItem>[];

    final existingIndex = currentItems.indexWhere(
      (item) => item.name == event.productName,
    );

    if (existingIndex >= 0) {
      final currentCount = currentItems[existingIndex].count;
      if (currentCount > 1) {
        // Decrease count if more than 1
        currentItems[existingIndex] = currentItems[existingIndex].copyWith(
          count: currentCount - 1,
        );
      } else {
        // Remove item if count is 1
        currentItems.removeAt(existingIndex);
      }
    }

    // Print cart items to logs
    log('Cart Items (after decrease):');
    for (var item in currentItems) {
      log('  - ${item.name}: ${item.count}');
    }

    emit(CartLoaded(currentItems));
  }

  void _onClearCart(ClearCart event, Emitter<CartState> emit) {
    emit(const CartLoaded([]));
  }
}

