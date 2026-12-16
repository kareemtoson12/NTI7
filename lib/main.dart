// Karim Toson || kareemtoson1@gmail.com || Tue Dec 15 2026 22:47:28

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti7/features/counter/cubit/counter_cubit.dart';
import 'package:nti7/features/product/product_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (context) => CounterCubit(),
        child: ProductScreen(),
      ),
    );
  }
}
