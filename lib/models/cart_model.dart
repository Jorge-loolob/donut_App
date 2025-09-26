// lib/models/cart_model.dart
import 'package:flutter/material.dart';

class CartModel extends ChangeNotifier {
  // list of items on sale
  final List<List<dynamic>> _shopItems = [
    // [name, price, color (MaterialColor), imagePath, isDonut]
    ["Birthday", "36", Colors.blue, "images/birthday_donut.png", true],
    ["Strawberry", "45", Colors.red, "images/strawberry_donut.png", true],
    ["Grape Ape", "84", Colors.purple, "images/grape_donut.png", true],
    ["Choco", "95", Colors.brown, "images/chocolate_donut.png", true],
    ["Organge", "25", Colors.orange, "images/orange_soda.png", false],
    ["cofee", "30", Colors.brown, "images/coffe_soda.png", false],
  ];

  // list of cart items
  final List<List<dynamic>> _cartItems = [];

  List<List<dynamic>> get shopItems => _shopItems;
  List<List<dynamic>> get cartItems => _cartItems;

  // add item to cart
  void addItemToCart(int index) {
    _cartItems.add(_shopItems[index]);
    notifyListeners();
  }

  // remove item from cart
  void removeItemFromCart(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }
}
