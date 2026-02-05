import 'package:flutter_demo/features/fav/model/item_model.dart';

class FavState {
  final List<ItemModel> allItems;
  final List<ItemModel> filteredItem;
  final String search;

  FavState({required this.allItems, required this.filteredItem, required this.search});

  FavState copyWith({
    List<ItemModel>? allItems,
    List<ItemModel>? filteredItem,
    String? search,
  }) {
    return FavState(
      allItems: allItems ?? this.allItems, 
      filteredItem: filteredItem ?? this.filteredItem, 
      search: search ?? this.search,
      );
  }
  
}