// lib/providers/cart_provider.dart
import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<Product, int> _items = {};

  int get itemCount => _items.values.fold(0, (sum, current) => sum + current);

  // Getter untuk mendapatkan Map items
  Map<Product, int> get items => Map.unmodifiable(_items);

  // Getter untuk menghitung total harga
  double get totalAmount {
    double total = 0.0;
    _items.forEach((product, quantity) {
      total += product.price * quantity;
    });
    return total;
  }

  void addItem(Product product) {
    if (_items.containsKey(product)) {
      _items[product] = _items[product]! + 1;
    } else {
      _items[product] = 1;
    }
    notifyListeners();
  }

  // Tambahkan method untuk membersihkan keranjang setelah checkout (simulasi)
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
