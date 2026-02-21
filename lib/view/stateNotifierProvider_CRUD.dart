import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_journey/model/crud_model.dart';

//state notifier provider

//provider
final operations = StateNotifierProvider<NotifierClass, List<Item>>((ref) {
  return NotifierClass();
});

//notifier
class NotifierClass extends StateNotifier<List<Item>> {
  NotifierClass() : super([]);
  //add function
  void addData(String name) {
    final newItem = Item(id: DateTime.now().toString(), name: name);
    state.add(newItem);
    state = state.toList();
  }

  //delete function
  void deleteData(String id) {
    state.removeWhere((item) => item.id == id);
    state = state.toList();
  }

  //update function
  void updateData(String id, String newName) {
    state = state.map((item) {
      if (item.id == id) {
        return Item(id: id, name: newName);
      }
      return item;
    }).toList();
  }
}
