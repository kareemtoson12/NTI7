import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti7/core/data_source/hive_data_source.dart';
import 'package:nti7/features/home/cubit/states.dart';
import 'package:nti7/features/home/models/person_model.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeIntialStates());
  DataSource dataSource = DataSource();

  Future<void> savePerson(PersonModel personData) async {
    await dataSource.saveData(personData);
    emit(HomeSaveStates());
  }

  Future<void> deleteData() async {
    await dataSource.deleteData();
    emit(HomeDeleteStates());
  }

  void getData() {
    PersonModel resultData = dataSource.getData();
    emit(HomeGetStates(personData: resultData));
  }
}
