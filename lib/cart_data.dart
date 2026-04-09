class CartItem {
  final String title;
  final String location;
  final String price;
  final String imageUrl;

  CartItem({
    required this.title,
    required this.location,
    required this.price,
    required this.imageUrl,
  });

  double get numericPrice {
    // Convert "₹2,500" or similar to a raw double like 2500.0
    final clean = price.replaceAll(RegExp(r'[^0-9]'), '');
    return double.tryParse(clean) ?? 0;
  }
}

class CartData {
  // Singleton pattern for simple mock state management
  static final CartData _instance = CartData._internal();
  factory CartData() => _instance;
  CartData._internal();

  final List<CartItem> items = [];

  double get totalPrice {
    return items.fold(0, (sum, item) => sum + item.numericPrice);
  }

  void clear() {
    items.clear();
  }
}
