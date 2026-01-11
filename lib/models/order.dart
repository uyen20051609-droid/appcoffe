import 'cart_item.dart'; // 🔴 BẮT BUỘC – KHÔNG ĐƯỢC THIẾU

class Order {
  final DateTime time;
  final List<CartItem> items;
  final int total;
  final String payment;

  Order({
    required this.time,
    required this.items,
    required this.total,
    required this.payment,
  });
}