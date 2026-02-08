import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_online_with_backend/src/core/color/app_colors.dart';
import 'package:food_online_with_backend/src/features/cart/cubit/cart_cubit.dart';
import 'package:food_online_with_backend/src/features/cart/cubit/cart_state.dart';
import 'package:food_online_with_backend/src/features/cart/models/coupon_models.dart';
import 'package:food_online_with_backend/src/features/cart/widgets/coupon_item_tile.dart';
import 'package:google_fonts/google_fonts.dart';

class AddCouponScreen extends StatefulWidget {
  const AddCouponScreen({super.key});

  @override
  State<AddCouponScreen> createState() => _AddCouponScreenState();
}

class _AddCouponScreenState extends State<AddCouponScreen> {
  Coupon? tempSelectedCoupon;

  @override
  void initState() {
    super.initState();
    context.read<CartCubit>().loadCoupons();
    tempSelectedCoupon = context.read<CartCubit>().state.selectedCoupon;
  }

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
                  "Cancel",
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.kulrang,
                  ),
                ),
              ),
            ),
            title: Text(
              "Add Coupon",
              style: GoogleFonts.poppins(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.ochqora,
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(top: 18, right: 20),
                child: GestureDetector(
                  onTap: () {
                    context.read<CartCubit>().selectCoupon(tempSelectedCoupon);
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Save",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.yashil,
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),
                const Divider(),
                const SizedBox(height: 24),
                Text(
                  "Select from these",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.kulrang,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: state.status == CartStatus.failure
                      ? Center(child: Text("Error: ${state.errorMessage}"))
                      : state.coupons.isEmpty
                      ? const Center(child: Text("No coupons found"))
                      : ListView.builder(
                          itemCount: state.coupons.length,
                          itemBuilder: (context, index) {
                            final coupon = state.coupons[index];
                            final isSelected =
                                tempSelectedCoupon?.code == coupon.code;

                            return CouponItemTile(
                              coupon: coupon,
                              isSelected: isSelected,
                              onTap: () {
                                setState(() {
                                  if (isSelected) {
                                    tempSelectedCoupon = null;
                                  } else {
                                    tempSelectedCoupon = coupon;
                                  }
                                });
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
