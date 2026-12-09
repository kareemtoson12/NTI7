// Karim Toson || kareemtoson1@gmail.com || Wed Dec 09 2026 19:07:12
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('News'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Center(child: Image.asset('assets/logo.png')),
    );
  }
}
