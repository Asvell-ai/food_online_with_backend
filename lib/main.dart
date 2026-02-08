import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_online_with_backend/src/features/cart/cubit/cart_cubit.dart';
import 'package:food_online_with_backend/src/features/cart/screens/cart/cart_screen.dart';
import 'package:food_online_with_backend/src/features/cart/service/api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => CartCubit(StoreApiService())
            ..loadFoods()
            ..loadCoupons(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const CartScreen(),
      ),
    );
  }
}
