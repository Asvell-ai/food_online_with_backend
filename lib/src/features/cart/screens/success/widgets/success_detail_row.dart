import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:food_online_with_backend/src/core/color/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class SuccessDetailRow extends StatelessWidget {
  final String iconPath;
  final String label;
  final String value;

  const SuccessDetailRow({
    super.key,
    required this.iconPath,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          SvgPicture.asset(iconPath),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: AppColors.ochqora,
              fontWeight: FontWeight.w400,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: AppColors.ochqora,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
