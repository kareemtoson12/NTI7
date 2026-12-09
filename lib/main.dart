// Karim Toson || kareemtoson1@gmail.com || Wed Dec 09 2026 16:36:02

import 'package:flutter/material.dart';
import 'package:nti7/news_screen.dart';

void main() {
  runApp(FirstApp());
}

class FirstApp extends StatelessWidget {
  const FirstApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: NewsScreen());
  }
}

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.black,
        height: double.infinity,
        width: double.infinity,
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            Text(' ahmed', style: TextStyle(color: Colors.amber, fontSize: 30)),
            Text(' ahmed', style: TextStyle(color: Colors.amber, fontSize: 30)),
          ],
        ),
      ),
    );
  }
}
