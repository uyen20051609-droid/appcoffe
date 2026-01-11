import 'package:flutter/material.dart';
import '../models/order.dart';

class OrderDetailScreen extends StatelessWidget {
  final Order order;
  const OrderDetailScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết đơn'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: order.items.length,
              itemBuilder: (_, i) {
                final item = order.items[i];
                return ListTile(
                  leading: CircleAvatar(
                    child: Text('${item.quantity}'),
                  ),
                  title: Text('${item.name} (${item.size})'),
                  trailing: Text(
                    '${item.price * item.quantity}đ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              'Tổng tiền: ${order.total}đ',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}