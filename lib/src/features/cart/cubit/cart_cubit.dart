import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_online_with_backend/src/features/cart/models/coupon_models.dart';
import 'package:food_online_with_backend/src/features/cart/models/food_model.dart';
import 'package:food_online_with_backend/src/core/config/app_config.dart';
import '../service/api_service.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final StoreApiService _apiService;

  CartCubit(this._apiService) : super(const CartState());

  Future<void> loadFoods() async {
    emit(state.copyWith(status: CartStatus.loading));
    try {
      print('DEBUG: Loading foods from ${AppConfig.baseUrl}/api/foods');
      final foods = await _apiService.fetchFoods();
      print('DEBUG: Successfully loaded ${foods.length} foods');
      if (foods.isNotEmpty) {
        print(
          'DEBUG: First food sample: Name="${foods.first.name}", Price=${foods.first.price}',
        );
      }
      emit(state.copyWith(status: CartStatus.success, foods: foods));
    } catch (e) {
      print('DEBUG: Error loading foods: $e');
      emit(
        state.copyWith(status: CartStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> loadCoupons() async {
    try {
      print('DEBUG: Loading coupons from ${AppConfig.baseUrl}/api/coupons');
      final coupons = await _apiService.fetchActiveCoupons();
      print('DEBUG: Successfully loaded ${coupons.length} coupons');
      if (coupons.isNotEmpty) {
        print(
          'DEBUG: First coupon sample: Code="${coupons.first.code}", Amount=${coupons.first.amount}',
        );
      }
      emit(state.copyWith(coupons: coupons));
    } catch (e) {
      print('DEBUG: Error loading coupons: $e');
    }
  }

  void addToCart(Food food) {
    final Map<int, int> updatedCart = Map.from(state.cartItems);
    updatedCart[food.id] = (updatedCart[food.id] ?? 0) + 1;
    emit(state.copyWith(cartItems: updatedCart));
    _calculateTotals();
  }

  void removeFromCart(Food food) {
    final Map<int, int> updatedCart = Map.from(state.cartItems);
    if (!updatedCart.containsKey(food.id)) return;

    if (updatedCart[food.id]! > 1) {
      updatedCart[food.id] = updatedCart[food.id]! - 1;
    } else {
      updatedCart.remove(food.id);
    }
    emit(state.copyWith(cartItems: updatedCart));
    _calculateTotals();
  }

  void selectCoupon(Coupon? coupon) {
    emit(state.copyWith(selectedCoupon: coupon));
    _calculateTotals();
  }

  void _calculateTotals() {
    double subtotal = 0;
    state.cartItems.forEach((foodId, quantity) {
      final food = state.foods.firstWhere((f) => f.id == foodId);
      subtotal += food.price * quantity;
    });

    double discount = 0;
    if (state.selectedCoupon != null) {
      discount = state.selectedCoupon!.amount;
    }

   
    double finalSubtotal = subtotal - discount;
    if (finalSubtotal < 0) finalSubtotal = 0;

    double total = finalSubtotal + state.deliveryCharges;
    
    if (state.cartItems.isEmpty) {
      total = 0;
      subtotal = 0;
      finalSubtotal = 0;
    }

    emit(state.copyWith(subtotal: subtotal, discount: discount, total: total));
  }
}
