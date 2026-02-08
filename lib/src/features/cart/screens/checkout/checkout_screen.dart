import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_online_with_backend/src/core/color/app_colors.dart';
import 'package:food_online_with_backend/src/features/cart/cubit/cart_cubit.dart';
import 'package:food_online_with_backend/src/features/cart/cubit/cart_state.dart';
import 'package:food_online_with_backend/src/features/cart/screens/checkout/widgets/checkout_info_card.dart';
import 'package:food_online_with_backend/src/features/cart/screens/success/success_screen.dart';
import 'package:food_online_with_backend/src/features/cart/widgets/order_pricing_section.dart';
import 'package:google_fonts/google_fonts.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.oq,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppColors.oq,
            leadingWidth: 80,
            leading: Padding(
              padding: const EdgeInsets.only(top: 18, left: 20),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Text(
                  "< Back",
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.kulrang,
                  ),
                ),
              ),
            ),
            title: Text(
              "Checkout",
              style: GoogleFonts.poppins(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.ochqora,
              ),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  const CheckoutInfoCard(
                    iconPath: "assets/icons/location.svg",
                    title: "Deliver to",
                    content: "Home - 123 Main St, Apt 4B",
                  ),
                  const CheckoutInfoCard(
                    iconPath: "assets/icons/credit_card.svg",
                    title: "Payment Method",
                    content: "Credit Card **** 1234",
                  ),
                  OrderPricingSection(state: state),
                  const SizedBox(height: 12),
                ],
              ),
            ),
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
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SuccessScreen(),
                          ),
                        );
                      },
                      child: Container(
                        height: 52,
                        decoration: BoxDecoration(
                          color: AppColors.yashil,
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
