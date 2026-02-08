import 'package:flutter/material.dart';
import 'package:food_online_with_backend/src/core/color/app_colors.dart';
import 'package:food_online_with_backend/src/features/cart/screens/place_order/place_order_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class CartBottomBar extends StatelessWidget {
  final double total;

  const CartBottomBar({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Padding(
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
            Flexible(
              child: Text(
                "\$${total.toStringAsFixed(2)}",
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ochqora,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              flex: 2,
              child: GestureDetector(
                onTap: total > 0
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PlaceOrderScreen(),
                          ),
                        );
                      }
                    : null,
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: total > 0 ? AppColors.yashil : AppColors.kulrang,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      "Proced to pay",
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
    );
  }
}
