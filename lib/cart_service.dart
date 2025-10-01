import 'package:flutter/material.dart';

class CartService extends ChangeNotifier {
  // Map produk => qty
  final Map<String, int> _items = {};

  Map<String, int> get items => _items;

  void addToCart(String product) {
    if (_items.containsKey(product)) {
      _items[product] = _items[product]! + 1;
    } else {
      _items[product] = 1;
    }
    notifyListeners();
  }

  void removeFromCart(String product) {
    _items.remove(product);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  int getQty(String product) {
    return _items[product] ?? 0;
  }

  double getSubtotal(Map<String, double> prices) {
    double subtotal = 0;
    _items.forEach((key, qty) {
      subtotal += (prices[key] ?? 0) * qty;
    });
    return subtotal;
  }
}
