import 'package:flutter/material.dart';

class BasketProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _items = [];

  List<Map<String, dynamic>> get items => _items;

  double get totalPrice {
    double total = 0;
    for (var item in _items) {
      total += item['price'] as double;
    }
    return total;
  }

  void addToBasket(Map<String, dynamic> product) {
    _items.add(product);
    notifyListeners();
  }

  void removeFromBasket(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void clearBasket() {
    _items.clear();
    notifyListeners();
  }
}
