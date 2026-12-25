import 'package:nti7/features/home/models/person_model.dart';

sealed class HomeStates {}

class HomeIntialStates extends HomeStates {}

class HomeSaveStates extends HomeStates {}

class HomeDeleteStates extends HomeStates {}

class HomeGetStates extends HomeStates {
  final PersonModel personData;

  HomeGetStates({required this.personData});
}
