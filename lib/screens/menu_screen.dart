import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/menu_item.dart';
import '../models/cart_item.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';
import 'history_screen.dart';
import 'stats_screen.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});
  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String keyword = '';

  final List<MenuItem> menu = [
    MenuItem(
      name: 'Cafe Sữa',
      prices: {'S': 15000, 'M': 20000},
      hot: true,
    ),
    MenuItem(
      name: 'Cafe Đen',
      prices: {'S': 15000, 'M': 20000},
    ),
    MenuItem(
      name: 'Bạc Xỉu',
      prices: {'M': 22000},
      isNew: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final filtered = keyword.isEmpty
        ? menu
        : menu.where((e) =>
            e.name.toLowerCase().contains(keyword.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Xe Đẩy Coffee'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HistoryScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const StatsScreen()),
            ),
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CartScreen()),
                ),
              ),
              if (cart.totalQuantity > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: Colors.red,
                    child: Text(
                      '${cart.totalQuantity}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Tìm món...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => keyword = v),
            ),
          ),
          Expanded(
            child: ListView.builder(itemCount: filtered.length,
              itemBuilder: (_, i) {
                final item = filtered[i];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text(item.prices.entries
                      .map((e) => '${e.key}: ${e.value}đ')
                      .join(' | ')),
                  trailing: IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () {
                      final size = item.prices.keys.first;
                      context.read<CartProvider>().addItem(
                            CartItem(
                              name: item.name,
                              size: size,
                              price: item.prices[size]!,
                            ),
                          );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}