import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  CartProvider() {
    loadCart();
  }

  void addItem(CartItem item) {
    final i = _items.indexWhere(
      (e) => e.name == item.name && e.size == item.size,
    );
    if (i >= 0) {
      _items[i].quantity++;
    } else {
      _items.add(item);
    }
    saveCart();
    notifyListeners();
  }

  void increase(CartItem item) {
    item.quantity++;
    saveCart();
    notifyListeners();
  }

  void decrease(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(item);
    }
    saveCart();
    notifyListeners();
  }

  void clear() {
    _items.clear();
    saveCart();
    notifyListeners();
  }

  int get total =>
      _items.fold(0, (s, e) => s + e.price * e.quantity);

  int get totalQuantity =>
      _items.fold(0, (s, e) => s + e.quantity);

  Future<void> saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(
      'cart',
      jsonEncode(_items.map((e) => {
            'name': e.name,
            'size': e.size,
            'price': e.price,
            'quantity': e.quantity,
          }).toList()),
    );
  }

  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('cart');
    if (raw == null) return;
    final List list = jsonDecode(raw);
    _items.clear();
    for (var e in list) {
      _items.add(CartItem(
        name: e['name'],
        size: e['size'],
        price: e['price'],
        quantity: e['quantity'],
      ));
    }
    notifyListeners();
  }
}