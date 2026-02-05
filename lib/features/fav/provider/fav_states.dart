import 'package:flutter_demo/features/fav/model/item_model.dart';
import 'package:flutter_demo/features/fav/provider/fav_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final favProvider = StateNotifierProvider<FavNotifier, FavState>((ref) {
  return FavNotifier(FavState(allItems: [], filteredItem: [], search: ""));
});

class FavNotifier extends StateNotifier<FavState> {
  FavNotifier(super.state);

  void addItem() {
    List<ItemModel> items = [
      ItemModel(id: 1, name: "Dell Laptop1", fav: true),
      ItemModel(id: 1, name: "Dell Laptop2", fav: true),
      ItemModel(id: 1, name: "Dell Laptop3", fav: false),
      ItemModel(id: 1, name: "Dell Laptop4", fav: true),
      ItemModel(id: 1, name: "Dell Laptop5", fav: false),
    ];

    state =  state.copyWith(allItems: items.toList(), filteredItem: items.toList());
  }

  void filterList(String search) {
    state = state.copyWith(filteredItem: _filterItems(state.allItems, search));
  }

  List<ItemModel> _filterItems(List<ItemModel> items, String search) {
    if (search.isEmpty) return items;

    return items.where((item) => item.name.toLowerCase().contains(search.toLowerCase())).toList();
  }
}