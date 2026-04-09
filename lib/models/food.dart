class Food {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final double rating;

  Food({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.rating,
  });
}

class CartItem {
  final Food food;
  int quantity;

  CartItem({
    required this.food,
    this.quantity = 1,
  });
}

// Simple Cart Provider (singleton for demo purposes to avoid extra dependencies)
class CartService {
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addToCart(Food food) {
    int index = _items.indexWhere((item) => item.food.id == food.id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(food: food));
    }
  }

  void removeFromCart(String foodId) {
    _items.removeWhere((item) => item.food.id == foodId);
  }

  void updateQuantity(String foodId, int delta) {
    int index = _items.indexWhere((item) => item.food.id == foodId);
    if (index >= 0) {
      _items[index].quantity += delta;
      if (_items[index].quantity <= 0) {
        _items.removeAt(index);
      }
    }
  }

  double get totalAmount {
    return _items.fold(0.0, (sum, item) => sum + (item.food.price * item.quantity));
  }

  void clear() {
    _items.clear();
  }
}
