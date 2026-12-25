// Karim Toson || kareemtoson1@gmail.com || Tue Dec 15 2026 22:47:28
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nti7/features/home/cubit/home_cubit.dart';
import 'package:nti7/features/home/home_screen.dart';
import 'package:nti7/features/home/models/person_model.dart';

void main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(PersonModelAdapter());
  await Hive.openBox('personBox');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(create: (context) => HomeCubit(), child: HomeScreen()),
    );
  }
}
