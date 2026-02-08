import 'package:food_online_with_backend/src/features/cart/models/food_model.dart';

class CartItem {
  final Food food;
  final int quantity;

  CartItem({
    required this.food,
    required this.quantity,
  });

  CartItem copyWith({int? quantity}) {
    return CartItem(
      food: food,
      quantity: quantity ?? this.quantity,
    );
  }
}
