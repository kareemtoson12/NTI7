// Karim Toson || kareemtoson1@gmail.com || Wed Dec 23 2026 18:46:36
sealed class HomeState {}

class HomeInitial extends HomeState {}

class SaveDataState extends HomeState {}

class GetDataState extends HomeState {
  final String name;

  GetDataState({required this.name});
}

class DeleteDataState extends HomeState {}

