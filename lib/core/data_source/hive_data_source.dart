// Karim Toson || kareemtoson1@gmail.com || Wed Dec 23 2026 17:27:05

import 'package:hive_flutter/adapters.dart';

class HiveDataSource {
  final Box _box = Hive.box('myBox');
  //CRUD Operations
  //create
  Future<void> create(String newName) async {
    await _box.put('name', newName);
  }

  String read() {
    return _box.get('name');
  }

  Future<void> delete() async {
    await _box.delete('name');
  }
}
