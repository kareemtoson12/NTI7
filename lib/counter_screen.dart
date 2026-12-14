// Karim Toson || kareemtoson1@gmail.com || Mon Dec 14 2026 16:30:52

import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Center(
            child: Text('Counter is $counter ', style: TextStyle(fontSize: 30)),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                counter++;
              });
              print(counter);
            },
            child: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
