// Karim Toson || kareemtoson1@gmail.com || Fri Dec 18 2026 17:28:39

sealed class HomeState {
  final List<String> todos;
  HomeState({required this.todos});
}

class HomeInitial extends HomeState {
  HomeInitial() : super(todos: []);
}

class HomeAdded extends HomeState {
  HomeAdded({required super.todos});
}

class HomeDeleted extends HomeState {
  HomeDeleted({required super.todos});
}
