// Karim Toson || kareemtoson1@gmail.com || Tue Dec 15 2026 22:47:28
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nti7/features/home/home_screen.dart';

void main() async {
  await Hive.initFlutter();
  await Hive.openBox('personBox');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen());
  }
}
