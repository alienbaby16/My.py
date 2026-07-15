import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  List<Map<String, String>> _items = [];

  // ✅ Mengembalikan list yang tidak bisa diubah dari luar (hindari peringatan "expose mutable list")
  List<Map<String, String>> get items => List.unmodifiable(_items);

  int get itemCount => _items.length;

  void addItem(Map<String, String> product) {
    _items.add(product);
    notifyListeners();
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  double _parsePrice(String price) {
    final cleaned = price.replaceAll(RegExp(r'[^0-9]'), '');
    return double.tryParse(cleaned) ?? 0;
  }

  double get totalPrice {
    double total = 0;
    for (final item in _items) {
      total += _parsePrice(item['price'] ?? 'Rp 0');
    }
    return total;
  }

  String get formattedTotal {
    final total = totalPrice.toInt();
    final str = total.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    );
    return 'Rp $str';
  }
}
