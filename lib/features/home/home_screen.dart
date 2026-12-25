import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti7/features/home/cubit/home_cubit.dart';
import 'package:nti7/features/home/cubit/states.dart';
import 'package:nti7/features/home/models/person_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: ageController,
              decoration: InputDecoration(labelText: 'Age'),
            ),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: () {
                    context.read<HomeCubit>().savePerson(
                      PersonModel(
                        name: nameController.text,
                        age: int.parse(ageController.text),
                      ),
                    );
                  },
                  child: Text('save'),
                ),
                ElevatedButton(
                  onPressed: () {
                    context.read<HomeCubit>().deleteData();
                  },
                  child: Text('delete'),
                ),
                ElevatedButton(
                  onPressed: () {
                    context.read<HomeCubit>().getData();
                  },
                  child: Text('get'),
                ),
              ],
            ),
            BlocBuilder<HomeCubit, HomeStates>(
              builder: (context, state) {
                if (state is HomeGetStates) {
                  return Text(
                    'My name ${state.personData.name} is  my age is${state.personData.age} ',
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
