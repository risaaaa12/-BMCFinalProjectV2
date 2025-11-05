import 'package:flutter/material.dart';

class CartProvider with ChangeNotifier {

  final List<Map<String, dynamic>> _cartItems = [];


  List<Map<String, dynamic>> get cartItems => List.unmodifiable(_cartItems);


  void addItem(String id, String name, double price, String imageUrl) {
    _cartItems.add({
      'id': id,
      'name': name,
      'price': price,
      'imageUrl': imageUrl,
    });
    notifyListeners();
  }


  void removeItem(String id) {
    _cartItems.removeWhere((item) => item['id'] == id);
    notifyListeners();
  }


  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }


  double get totalPrice =>
      _cartItems.fold(0.0, (sum, item) => sum + (item['price'] ?? 0.0));


  int get itemCount => _cartItems.length;

  void removeFromCart(Map<String, dynamic> item) {}
}
