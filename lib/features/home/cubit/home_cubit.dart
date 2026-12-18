// Karim Toson || kareemtoson1@gmail.com || Fri Dec 18 2026 17:28:49

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti7/features/home/cubit/states.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  void addTodo(String todoTitle) {
    List<String> updatedTodos = List.from(state.todos);
    updatedTodos.add(todoTitle);
    emit(HomeAdded(todos: updatedTodos));
  }

  //delete item
  void deleteTodo(int index) {
    List<String> updatedTodos = List.from(state.todos);
    updatedTodos.removeAt(index);
    emit(HomeDeleted(todos: updatedTodos));
  }
}
