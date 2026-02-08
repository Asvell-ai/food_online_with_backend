import 'package:flutter/material.dart';
import 'package:food_online_with_backend/src/core/color/app_colors.dart';
import 'package:food_online_with_backend/src/features/cart/models/coupon_models.dart';
import 'package:google_fonts/google_fonts.dart';

class CouponItemTile extends StatelessWidget {
  final Coupon coupon;
  final bool isSelected;
  final VoidCallback onTap;

  const CouponItemTile({
    super.key,
    required this.coupon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 75,
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: isSelected
              ? AppColors.yashil.withValues(alpha: 0.1)
              : AppColors.oq_500,
          border: isSelected ? Border.all(color: AppColors.yashil) : null,
        ),
        child: Row(
          children: [
            if (coupon.picture != null)
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15),
                  bottomLeft: Radius.circular(15),
                ),
                child: Image.network(
                  coupon.picture!,
                  width: 100,
                  height: 75,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    coupon.code,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ochqora,
                    ),
                  ),
                  Text(
                    coupon.description,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: AppColors.kulrang,
                      fontWeight: FontWeight.w400,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Icon(
                isSelected ? Icons.check_circle : Icons.circle_outlined,
                color: isSelected ? AppColors.yashil : AppColors.kulrang,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
