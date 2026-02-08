import 'package:flutter/material.dart';
import 'package:food_online_with_backend/src/features/cart/cubit/cart_state.dart';

class OrderPricingSection extends StatelessWidget {
  final CartState state;

  const OrderPricingSection({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Subtotal"),
              Text("\$${state.subtotal.toStringAsFixed(2)}"),
            ],
          ),
        ),
        const SizedBox(height: 8),
        if (state.discount > 0) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Coupon Discount"),
                Text(
                  "-\$${state.discount.toStringAsFixed(2)}",
                  style: const TextStyle(color: Colors.red),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Delivery Charges"),
              Text("+\$${state.deliveryCharges.toStringAsFixed(2)}"),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Divider(color: Colors.grey),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Total"),
              Text(
                "\$${state.total.toStringAsFixed(2)}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
