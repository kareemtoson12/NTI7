// Karim Toson || kareemtoson1@gmail.com || Mon Dec 14 2026 18:45:24

import 'package:flutter/material.dart';
import 'package:nti7/core/colors_manager.dart';
import 'package:nti7/core/style_manager.dart';

class GenderCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final Function() ontap;

  const GenderCard({
    super.key,
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: ontap,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            color: isSelected
                ? ColorsManager.secColor
                : Colors.grey.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              Icon(icon, size: 110, color: Colors.white),
              Text(title, style: StyleManager.white30Bold),
            ],
          ),
        ),
      ),
    );
  }
}
