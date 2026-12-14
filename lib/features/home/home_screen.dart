// Karim Toson || kareemtoson1@gmail.com || Mon Dec 14 2026 17:19:41

import 'package:flutter/material.dart';
import 'package:nti7/core/colors_manager.dart';
import 'package:nti7/core/style_manager.dart';
import 'package:nti7/features/home/widgets/gender_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String genderName = '';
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

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                GenderCard(
                  icon: Icons.male,
                  title: 'Male',
                  isSelected: genderName == 'male',
                  ontap: () {
                    setState(() {
                      genderName = 'male';
                    });
                  },
                ),
                GenderCard(
                  icon: Icons.female,
                  title: 'Female',
                  isSelected: genderName == 'female',
                  ontap: () {
                    setState(() {
                      genderName = 'female';
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
