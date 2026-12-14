// Karim Toson || kareemtoson1@gmail.com || Mon Dec 14 2026 19:49:38

import 'package:flutter/material.dart';
import 'package:nti7/core/style_manager.dart';

class AgeAndWieghtCard extends StatefulWidget {
  int age;
  int wieght;
  bool isAge;

  AgeAndWieghtCard({
    super.key,
    required this.age,
    required this.wieght,
    required this.isAge,
  });

  @override
  State<AgeAndWieghtCard> createState() => _AgeAndWieghtCardState();
}

class _AgeAndWieghtCardState extends State<AgeAndWieghtCard> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: Colors.grey.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(
              widget.isAge ? 'Age' : 'Wieght',
              style: StyleManager.white30Bold,
            ),
            Text(
              widget.isAge ? widget.age.toString() : widget.wieght.toString(),
              style: StyleManager.white30Bold,
            ),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      widget.isAge ? widget.age-- : widget.wieght--;
                    });
                  },
                  child: Icon(Icons.remove),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      widget.isAge ? widget.age++ : widget.wieght++;
                    });
                  },
                  child: Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
