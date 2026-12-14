// Karim Toson || kareemtoson1@gmail.com || Mon Dec 14 2026 17:19:41

import 'package:flutter/material.dart';
import 'package:nti7/core/colors_manager.dart';
import 'package:nti7/core/style_manager.dart';
import 'package:nti7/features/home/widgets/age_and_weight.dart';
import 'package:nti7/features/home/widgets/gender_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String genderName = '';
  double height = 150;
  int age = 20;
  int weight = 150;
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

            SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text('height', style: StyleManager.white30Bold),
                  Text(
                    '${height.toInt()} cm ',
                    style: StyleManager.white30Bold,
                  ),
                  Slider(
                    activeColor: ColorsManager.secColor,
                    min: 100,
                    max: 200,
                    value: height,
                    onChanged: (value) {
                      setState(() {
                        height = value;
                      });
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            Row(
              children: [
                AgeAndWieghtCard(isAge: true, age: age, wieght: weight),
                AgeAndWieghtCard(isAge: false, age: age, wieght: weight),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
