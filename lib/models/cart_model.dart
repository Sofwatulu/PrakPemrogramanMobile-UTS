// lib/models/cart_model.dart

import 'package:perfect_shoes_uts/models/shoe_model.dart';

class CartItem {
  final Shoe shoe;
  final String selectedSize;
  int quantity;

  CartItem({
    required this.shoe,
    required this.selectedSize,
    this.quantity = 1,
  });
}

class Cart {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addItem(Shoe shoe, String size) {
    for (var item in _items) {
      if (item.shoe.id == shoe.id && item.selectedSize == size) {
        item.quantity++;
        return;
      }
    }
    _items.add(CartItem(shoe: shoe, selectedSize: size));
  }

  void removeItem(CartItem item) {
    _items.remove(item);
  }

  void clearCart() {
    _items.clear();
  }

  double get totalprice {
    double total = 0.0;
    for (var item in _items) {
      total += item.shoe.price * item.quantity;
    }
    return total;
  }
}