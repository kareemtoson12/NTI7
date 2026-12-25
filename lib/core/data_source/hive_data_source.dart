import 'package:hive/hive.dart';
import 'package:nti7/features/home/models/person_model.dart';

class DataSource {
  final Box _box = Hive.box('personBox');
  //CRUD
  Future<void> saveData(PersonModel personData) async {
    await _box.put('person', personData);
  }
}
