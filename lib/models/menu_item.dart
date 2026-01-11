class MenuItem {
  final String name;
  final Map<String, int> prices;
  final String? images; // ✅ OPTIONAL
  final bool hot;
  final bool isNew;

  MenuItem({
    required this.name,
    required this.prices,
    this.images, // ❌ KHÔNG required
    this.hot = false,
    this.isNew = false,
  });
}