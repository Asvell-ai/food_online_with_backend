import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_online_with_backend/src/core/color/app_colors.dart';
import 'package:food_online_with_backend/src/features/cart/cubit/cart_cubit.dart';
import 'package:food_online_with_backend/src/features/cart/cubit/cart_state.dart';
import 'package:food_online_with_backend/src/features/cart/screens/cart/cart_screen.dart';
import 'package:food_online_with_backend/src/features/cart/screens/success/widgets/success_detail_row.dart';
import 'package:google_fonts/google_fonts.dart';

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.oq,
          appBar: AppBar(
            backgroundColor: AppColors.oq,
            leading: IconButton(
              icon: Icon(CupertinoIcons.xmark, color: AppColors.kulrang),
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const CartScreen()),
                  (route) => false,
                );
              },
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 135),
                Image.asset(
                  "assets/images/checkout.png",
                  height: 72,
                  width: 72,
                  fit: BoxFit.contain,
                ),
                Text(
                  "Yay! Your order",
                  style: GoogleFonts.poppins(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ochqora,
                  ),
                ),
                Text(
                  "has been placed.",
                  style: GoogleFonts.poppins(
                    fontSize: 32,
                    color: AppColors.ochqora,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  "Your order would be delivered in the 30 mins atmost",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: AppColors.ochqora,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                const SuccessDetailRow(
                  iconPath: "assets/icons/soat.svg",
                  label: "Estimated time",
                  value: "30 mins",
                ),
                const SuccessDetailRow(
                  iconPath: "assets/icons/location.svg",
                  label: "Deliver to",
                  value: "Home",
                ),
                SuccessDetailRow(
                  iconPath: "assets/icons/credit_card.svg",
                  label: "Amount Paid",
                  value: "\$${state.total.toStringAsFixed(2)}",
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (context) => const CartScreen(),
                      ),
                      (route) => false,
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
                        "Track my order",
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.oq,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        );
      },
    );
  }
}
