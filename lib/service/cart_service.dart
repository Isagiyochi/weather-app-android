import 'dart:math';
class CartService {
  // Singleton instance
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;

  CartService._internal();

  // Global cart list
  final List<Map<String, dynamic>> cartItems = [];

  void addToCart(Map<String, dynamic> item) {
    // check if item exists
    final index = cartItems.indexWhere((i) => i["name"] == item["name"]);

    if (index != -1) {
      cartItems[index]["qty"]++;
    } else {
      cartItems.add({
        "name": item["name"],
        "price": item["price"],
        "qty": 1,
        "image": item["image"],
      });
    }
  }

  void removeFromCart(int index) {
    cartItems.removeAt(index);
  }

  void increaseQty(int index) {
    cartItems[index]["qty"]++;
  }

  void decreaseQty(int index) {
    if (cartItems[index]["qty"] > 1) {
      cartItems[index]["qty"]--;
    }
  }

  int get totalAmount {
    int total = 0;
    for (var item in cartItems) {
      int total = (item["price"] * item["qty"]).toInt();
    }
    return total;
  }
}
