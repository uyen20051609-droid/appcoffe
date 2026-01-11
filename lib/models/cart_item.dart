class CartItem {
  final String name;
  final String size;
  final int price;
  int quantity;

  CartItem({
    required this.name,
    required this.size,
    required this.price,
    this.quantity = 1,
  });
}