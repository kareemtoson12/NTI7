// Karim Toson || kareemtoson1@gmail.com || Mon Dec 14 2026 17:19:41

import 'package:flutter/material.dart';
import 'package:nti7/core/colors_manager.dart';
import 'package:nti7/core/style_manager.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primalryColor,
      appBar: AppBar(
        title: Text('BMI', style: StyleManager.white30Bold),
        centerTitle: true,
        backgroundColor: ColorsManager.primalryColor,
        elevation: 10,
        shadowColor: Colors.black,
      ),
    );
  }
}
