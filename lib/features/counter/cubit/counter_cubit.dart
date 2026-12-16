// Karim Toson || kareemtoson1@gmail.com || Wed Dec 16 2026 17:14:45

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti7/features/counter/cubit/states.dart';

class CounterCubit extends Cubit<CounterStates> {
  CounterCubit() : super(InitialState(counter: 0));

  void incrementCounter() {
    emit(IncrementalState(counter: state.counter + 1));
  }
}
