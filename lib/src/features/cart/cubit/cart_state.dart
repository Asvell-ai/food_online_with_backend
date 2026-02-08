import 'package:equatable/equatable.dart';
import 'package:food_online_with_backend/src/features/cart/models/coupon_models.dart';
import 'package:food_online_with_backend/src/features/cart/models/food_model.dart';

enum CartStatus { initial, loading, success, failure }

class CartState extends Equatable {
  final List<Food> foods;
  final Map<int, int> cartItems; 
  final List<Coupon> coupons;
  final Coupon? selectedCoupon;
  final double subtotal;
  final double deliveryCharges;
  final double discount;
  final double total;
  final CartStatus status;
  final String? errorMessage;

  const CartState({
    this.foods = const [],
    this.cartItems = const {},
    this.coupons = const [],
    this.selectedCoupon,
    this.subtotal = 0,
    this.deliveryCharges = 3.99,
    this.discount = 0,
    this.total = 0,
    this.status = CartStatus.initial,
    this.errorMessage,
  });

  CartState copyWith({
    List<Food>? foods,
    Map<int, int>? cartItems,
    List<Coupon>? coupons,
    Coupon? selectedCoupon,
    double? subtotal,
    double? deliveryCharges,
    double? discount,
    double? total,
    CartStatus? status,
    String? errorMessage,
  }) {
    return CartState(
      foods: foods ?? this.foods,
      cartItems: cartItems ?? this.cartItems,
      coupons: coupons ?? this.coupons,
      selectedCoupon: selectedCoupon ?? this.selectedCoupon,
      subtotal: subtotal ?? this.subtotal,
      deliveryCharges: deliveryCharges ?? this.deliveryCharges,
      discount: discount ?? this.discount,
      total: total ?? this.total,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    foods,
    cartItems,
    coupons,
    selectedCoupon,
    subtotal,
    deliveryCharges,
    discount,
    total,
    status,
    errorMessage,
  ];
}
