import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/order_provider.dart';
import '../models/cart_item.dart';

const primaryBlue = Color(0xFF6F8FD8);
const bgGray = Color(0xFFF5F6FA);

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final orders = context.read<OrderProvider>();

    return Scaffold(
        backgroundColor: bgGray,
        appBar: AppBar(
          backgroundColor: primaryBlue,
          title: const Text('Giỏ hàng'),
        ),
        body: Column(
            children: [
        Expanded(
        child: cart.items.isEmpty
            ? const Center(child: Text('Chưa có món'))
        : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: cart.items.length,
                itemBuilder: (_, i) {
                final item = cart.items[i];
                return _cartItem(context, cart, item);
                },
                ),
                ),

                /// ====== TỔNG TIỀN ======
                Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                'Tổng tiền: ${cart.total}đ',
                style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryBlue,
                ),
                ),
                ),

                /// ====== BUTTON ======
                Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: Row(
                children: [
                Expanded(
                child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                backgroundColor: primaryBlue,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                ),
                ),
                onPressed: () =>
                _checkout(context, orders, cart, 'QR'),
                child: const Text('Thanh toán QR'),
                ),
                ),
                const SizedBox(width: 12),
                Expanded(
                child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                ),
                ),
                      onPressed: () =>
                      _checkout(context, orders, cart, 'CASH'),
                      child: const Text('Tiền mặt'),
                    ),
                  ),
                ],),
              ),
            ],
        ),
    );
  }

  /// ====== ITEM ======
  Widget _cartItem(
      BuildContext context, CartProvider cart, CartItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: primaryBlue,
            child: Text(
              '${item.quantity}',
              style: const TextStyle(color: Colors.white),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${item.name} (${item.size})',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('${item.price}đ / ly'),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.remove_circle_outline),
            onPressed: () => cart.decrease(item),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () => cart.increase(item),
          ),
        ],
      ),
    );
  }

  void _checkout(BuildContext context, OrderProvider orders,
      CartProvider cart, String method) {
    if (cart.items.isEmpty) return;

    orders.addOrder(
      items: cart.items,
      total: cart.total,
      payment: method,
    );

    cart.clear();
    Navigator.pop(context);
  }
}