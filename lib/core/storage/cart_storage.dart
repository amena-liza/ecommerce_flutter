import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/cart_item.dart';

/// Handles persistence of cart items using shared_preferences.
class CartStorage {
  static const String _keyCart = 'cart_items_v1';

  Future<void> saveCart(List<CartItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString(_keyCart, encoded);
  }

  Future<List<CartItem>> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_keyCart);
    if (jsonString == null || jsonString.isEmpty) return <CartItem>[];
    final decoded = jsonDecode(jsonString) as List<dynamic>;
    return decoded
        .cast<Map<String, dynamic>>()
        .map<CartItem>((m) => CartItem.fromJson(m))
        .toList();
  }

  Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyCart);
  }
}
