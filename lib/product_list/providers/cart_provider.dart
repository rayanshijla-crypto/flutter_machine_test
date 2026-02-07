import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_machine_test/product_list/model/product_model.dart';
import 'package:shared_preferences/shared_preferences.dart';


class CartProvider extends ChangeNotifier {
  Map<int, int> _cart = {};

  Map<int, int> get cart => _cart;

  CartProvider() {
    loadCart();
  }

  void addToCart(ProductModel product) {
    _cart.update(product.id, (value) => value + 1, ifAbsent: () => 1);
    saveCart();
    notifyListeners();
  }

  void increase(int productId) {
    _cart[productId] = _cart[productId]! + 1;
    saveCart();
    notifyListeners();
  }

  void decrease(int productId) {
    if (_cart[productId]! > 1) {
      _cart[productId] = _cart[productId]! - 1;
    } else {
      _cart.remove(productId);
    }
    saveCart();
    notifyListeners();
  }

  double totalPrice(List<ProductModel> products) {
    double total = 0;
    _cart.forEach((id, qty) {
      final product = products.firstWhere((p) => p.id == id);
      total += product.price * qty;
    });
    return total;
  }

  Future<void> saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('cart', jsonEncode(_cart));
  }

  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('cart');
    if (data != null) {
      _cart = Map<int, int>.from(jsonDecode(data));
      notifyListeners();
    }
  }
}
