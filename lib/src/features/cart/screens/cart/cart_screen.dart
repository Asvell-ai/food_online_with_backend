import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:food_online_with_backend/src/core/color/app_colors.dart';
import 'package:food_online_with_backend/src/features/cart/cubit/cart_cubit.dart';
import 'package:food_online_with_backend/src/features/cart/cubit/cart_state.dart';
import 'package:food_online_with_backend/src/features/cart/screens/cart/widgets/cart_bottom_bar.dart';
import 'package:food_online_with_backend/src/features/cart/widgets/cart_item_tile.dart';
import 'package:google_fonts/google_fonts.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.oq,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppColors.oq,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset("assets/icons/cart.svg"),
                const SizedBox(width: 8),
                Text(
                  "Carts",
                  style: GoogleFonts.poppins(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xff363A33),
                  ),
                ),
              ],
            ),
          ),
          body: RefreshIndicator(
            onRefresh: () async {
              context.read<CartCubit>().loadFoods();
              context.read<CartCubit>().loadCoupons();
            },
            child: Column(
              children: [
                Expanded(
                  child:
                      state.foods.isEmpty && state.status != CartStatus.loading
                      ? ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: [
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.7,
                              child: const Center(
                                child: Text("No products found"),
                              ),
                            ),
                          ],
                        )
                      : ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          itemCount: state.foods.length,
                          itemBuilder: (context, index) {
                            final food = state.foods[index];
                            final quantity = state.cartItems[food.id] ?? 0;

                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: CartItemTile(
                                food: food,
                                quantity: quantity,
                              ),
                            );
                          },
                        ),
                ),
                if (state.status == CartStatus.loading && state.foods.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(20.0),
                    child: CircularProgressIndicator(),
                  ),
              ],
            ),
          ),
          bottomNavigationBar: CartBottomBar(total: state.total),
        );
      },
    );
  }
}
