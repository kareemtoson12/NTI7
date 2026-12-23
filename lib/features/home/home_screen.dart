// Karim Toson || kareemtoson1@gmail.com || Wed Dec 23 2026 18:43:06

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController controller = TextEditingController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          TextField(controller: controller),
          Row(
            mainAxisAlignment: .spaceEvenly,
            children: [
              ElevatedButton(onPressed: () {}, child: Text('ADD')),
              ElevatedButton(onPressed: () {}, child: Text('get')),
              ElevatedButton(onPressed: () {}, child: Text('delete')),
            ],
          ),
        ],
      ),
    );
  }
}
