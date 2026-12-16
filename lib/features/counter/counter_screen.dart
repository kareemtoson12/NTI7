// Karim Toson || kareemtoson1@gmail.com || Wed Dec 16 2026 16:34:32
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti7/features/counter/cubit/counter_cubit.dart';
import 'package:nti7/features/counter/cubit/states.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    print('parent build');
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          BlocBuilder<CounterCubit, CounterStates>(
            builder: (context, state) {
              return Center(
                child: Text("${state.counter}", style: TextStyle(fontSize: 30)),
              );
            },
          ),
          ElevatedButton(
            onPressed: () {
              context.read<CounterCubit>().incrementCounter();

              print('child build');
            },
            child: Icon(Icons.add),
          ),

          TextField(
            decoration: InputDecoration(border: OutlineInputBorder()),
            onChanged: (value) {
              print(value);
            },
          ),
        ],
      ),
    );
  }
}
