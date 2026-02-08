import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:food_online_with_backend/src/core/color/app_colors.dart';
import 'package:food_online_with_backend/src/features/cart/cubit/cart_cubit.dart';
import 'package:food_online_with_backend/src/features/cart/cubit/cart_state.dart';
import 'package:food_online_with_backend/src/features/cart/screens/add_coupon/add_coupon_screen.dart';
import 'package:food_online_with_backend/src/features/cart/screens/checkout/checkout_screen.dart';
import 'package:food_online_with_backend/src/features/cart/widgets/cart_item_tile.dart';
import 'package:food_online_with_backend/src/features/cart/widgets/order_pricing_section.dart';
import 'package:google_fonts/google_fonts.dart';

class PlaceOrderScreen extends StatefulWidget {
  const PlaceOrderScreen({super.key});

  @override
  State<PlaceOrderScreen> createState() => _PlaceOrderScreenState();
}

class _PlaceOrderScreenState extends State<PlaceOrderScreen> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        final cartEntries = state.cartItems.entries.toList();

        return Scaffold(
          backgroundColor: AppColors.oq,
          appBar: AppBar(
            leadingWidth: 80,
            centerTitle: true,
            leading: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Padding(
                padding: const EdgeInsets.only(top: 18, left: 20),
                child: Text(
                  "< Back",
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ochqora,
                  ),
                ),
              ),
            ),
            backgroundColor: AppColors.oq,
            title: Text(
              "Place order",
              style: GoogleFonts.poppins(
                fontSize: 17,
                color: AppColors.ochqora,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          body: state.cartItems.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Your cart is empty"),
                    ],
                  ),
                )
              : ListView(
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      transitionBuilder:
                          (Widget child, Animation<double> animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                      child: ListView.builder(
                        key: ValueKey(_isExpanded),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: (_isExpanded || cartEntries.length <= 3)
                            ? cartEntries.length
                            : 3,
                        itemBuilder: (context, index) {
                          final foodId = cartEntries[index].key;
                          final quantity = cartEntries[index].value;
                          final food = state.foods.firstWhere(
                            (f) => f.id == foodId,
                          );

                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: CartItemTile(food: food, quantity: quantity),
                          );
                        },
                      ),
                    ),
                    if (!_isExpanded && cartEntries.length > 3)
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _isExpanded = true;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Text(
                              "+${cartEntries.length - 3} more",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.yashil,
                              ),
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 21),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AddCouponScreen(),
                            ),
                          );
                        },
                        child: Container(
                          height: 48,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xffF9FAF8),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 21, right: 16),
                            child: Row(
                              children: [
                                SvgPicture.asset("assets/icons/coupon.svg"),
                                const SizedBox(width: 8),
                                Text(
                                  state.selectedCoupon != null
                                      ? "Coupon: ${state.selectedCoupon!.code}"
                                      : "Add a coupon",
                                  style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    color: state.selectedCoupon != null
                                        ? AppColors.yashil
                                        : const Color(0xff91958E),
                                  ),
                                ),
                                const Spacer(),
                                const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 15,
                                  color: Color(0xff91958E),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    OrderPricingSection(state: state),
                    const SizedBox(height: 12),
                  ],
                ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              height: 72,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.oq,
                border: const Border(top: BorderSide(color: Colors.grey)),
              ),
              child: Row(
                children: [
                  Text(
                    "\$${state.total.toStringAsFixed(2)}",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ochqora,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: state.cartItems.isNotEmpty
                          ? () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const CheckoutScreen(),
                                ),
                              );
                            }
                          : null,
                      child: Container(
                        height: 52,
                        decoration: BoxDecoration(
                          color: state.cartItems.isNotEmpty
                              ? AppColors.yashil
                              : AppColors.kulrang,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: Text(
                            "Continue",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.oq,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
