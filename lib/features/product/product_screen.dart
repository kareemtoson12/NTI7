// Karim Toson || kareemtoson1@gmail.com || Wed Dec 16 2026 19:32:27

import 'package:flutter/material.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text('item'),
              IconButton(onPressed: () {}, icon: Icon(Icons.favorite)),
            ],
          );
        },
      ),
    );
  }
}
