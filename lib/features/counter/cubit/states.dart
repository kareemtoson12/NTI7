// Karim Toson || kareemtoson1@gmail.com || Wed Dec 16 2026 17:14:30

abstract class CounterStates {
  final int counter;

  CounterStates({required this.counter});
}

class InitialState extends CounterStates {
  InitialState({required super.counter});
}

class IncrementalState extends CounterStates {
  IncrementalState({required super.counter});
}
