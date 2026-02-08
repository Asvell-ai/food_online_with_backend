import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:food_online_with_backend/src/core/color/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class CheckoutInfoCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String content;
  final VoidCallback? onTap;

  const CheckoutInfoCard({
    super.key,
    required this.iconPath,
    required this.title,
    required this.content,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: AppColors.oq_500,
      ),
      child: ListTile(
        onTap: onTap,
        leading: SvgPicture.asset(iconPath),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 20,
          color: AppColors.kulrang,
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: AppColors.kulrang,
                fontWeight: FontWeight.w400,
              ),
            ),
            Text(
              content,
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: AppColors.ochqora,
                fontWeight: FontWeight.w400,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
