class ItemModel {
  final int id;
  final String name;
  final bool fav;

  ItemModel({required this.id, required this.name, required this.fav});

  ItemModel copyWith({
    int? id,
    String? name,
    bool? fav,
  }) {
    return ItemModel(
      id: id ?? this.id, 
      name: name ?? this.name, 
      fav: fav ?? this.fav
      );
  }
}