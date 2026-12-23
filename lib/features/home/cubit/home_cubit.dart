// Karim Toson || kareemtoson1@gmail.com || Wed Dec 23 2026 18:46:43

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti7/core/data_source/hive_data_source.dart';
import 'package:nti7/features/home/cubit/states.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  final HiveDataSource _dataSource = HiveDataSource();

  //SAVE
  Future<void> saveName(String newName) async {
    await _dataSource.create(newName);
    emit(SaveDataState());
  }

  //get name
  void getName() {
    String name = _dataSource.read();
    emit(GetDataState(name: name));
  }

  //delete
  Future<void> deleteName() async {
    await _dataSource.delete();
    emit(DeleteDataState());
  }
}
