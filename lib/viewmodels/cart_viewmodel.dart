import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartViewModel extends ChangeNotifier {
  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => List.unmodifiable(_cartItems);

  double get totalPrice {
    return _cartItems.fold(0, (sum, item) => sum + item.subtotal);
  }

  void addToCart(Product product) {
    final existingItemIndex = _cartItems.indexWhere((item) => item.product.id == product.id);

    if (existingItemIndex >= 0) {
      _cartItems[existingItemIndex].quantity++;
    } else {
      _cartItems.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void increaseQuantity(int productId) {
    final item = _cartItems.firstWhere((item) => item.product.id == productId);
    item.quantity++;
    notifyListeners();
  }

  void decreaseQuantity(int productId) {
    final itemIndex = _cartItems.indexWhere((item) => item.product.id == productId);
    if (itemIndex >= 0) {
      if (_cartItems[itemIndex].quantity > 1) {
        _cartItems[itemIndex].quantity--;
      } else {
        _cartItems.removeAt(itemIndex);
      }
      notifyListeners();
    }
  }

  void removeItem(int productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  bool isInCart(int productId) {
    return _cartItems.any((item) => item.product.id == productId);
  }

  int getItemQuantity(int productId) {
    final item = _cartItems.firstWhere(
          (item) => item.product.id == productId,
      orElse: () => CartItem(product: Product(
        id: 0,
        title: '',
        price: 0,
        description: '',
        category: '',
        image: '',
        rating: Rating(rate: 0, count: 0),
      )),
    );
    return item.quantity;
  }
}