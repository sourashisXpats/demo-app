import 'package:drift/drift.dart';

@UseRowClass(ArtistEntity)
class Artist extends Table {
  IntColumn get id => integer()();
  TextColumn? get name => text().nullable()();
  IntColumn? get age => integer().nullable()();
  TextColumn? get musicStyle => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class ArtistEntity {
  final int id;
  final String? name;
  final int? age;
  final String? musicStyle;
  ArtistEntity({
    required this.id,
    this.name,
    this.age,
    this.musicStyle,
  });
}