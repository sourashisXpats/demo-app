import 'package:flutter_demo/features/todo/item.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final itemProvider = StateNotifierProvider<ItemNotifier, List<Item>>((ref) {
  return ItemNotifier([]);
});

class ItemNotifier extends StateNotifier<List<Item>> {
  ItemNotifier(super.state);

  void addItem(String name) {
    final item = Item(id: DateTime.now().toString(), name: name);
    state.add(item);
    state = state.toList();
  }

  void deleteItem(String id) {
    state.removeWhere((item) => item.id == id);
    state = state.toList();
  }

  void updateItem(String id, String name) {
    int foundedIdx = state.indexWhere((item) => item.id == id);
    state[foundedIdx].name = name;
    state = state.toList();
  }
  
}