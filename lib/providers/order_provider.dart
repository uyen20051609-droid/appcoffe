import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class OrderProvider extends ChangeNotifier {
  final List<Order> _orders = [];

  /// ✅ Getter dùng chung (tránh lỗi orders not defined)
  List<Order> get orders => _orders;

  /// Đơn trong ngày hôm nay
  List<Order> get todayOrders {
    final now = DateTime.now();
    return _orders.where((o) =>
        o.time.day == now.day &&
        o.time.month == now.month &&
        o.time.year == now.year
    ).toList();
  }

  /// Thêm đơn hàng
  void addOrder({
    required List<CartItem> items,
    required int total,
    required String payment,
  }) {
    _orders.add(
      Order(
        time: DateTime.now(),
        items: List<CartItem>.from(items),
        total: total,
        payment: payment,
      ),
    );
    notifyListeners();
  }

  /// Tổng số ly bán hôm nay
  int get totalCupsSold {
    int total = 0;
    for (final order in todayOrders) {
      for (final item in order.items) {
        total += item.quantity;
      }
    }
    return total;
  }

  /// Tổng doanh thu hôm nay
  int get totalRevenue {
    int sum = 0;
    for (final o in todayOrders) {
      sum += o.total;
    }
    return sum;
  }

  /// ✅ Tổng số ly theo từng size (FIX num → int)
 /// ✅ Tổng số ly theo từng size
  Map<String, int> get cupsBySize {
    final Map<String, int> map = {
      'S': 0,
      'M': 0,
      'L': 0,
    };

    for (final o in todayOrders) {
      for (final i in o.items) {
        map[i.size] = (map[i.size] ?? 0) + i.quantity;
      }
    }

    return map;
  }
}