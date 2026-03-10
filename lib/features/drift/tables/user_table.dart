import 'package:drift/drift.dart';

@UseRowClass(UserEntity)
class User extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get musicStyle => text()();
  TextColumn get favouriteSongName => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class UserEntity {
  final int id;
  final String name;
  final String musicStyle;
  final String favouriteSongName;
  UserEntity({
    required this.id,
    required this.name,
    required this.musicStyle,
    required this.favouriteSongName,
  });
}
