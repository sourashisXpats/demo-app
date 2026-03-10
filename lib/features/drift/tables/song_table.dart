import 'package:drift/drift.dart';

@UseRowClass(SongEntity)
class Song extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  IntColumn get duration => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class SongEntity {
  final int id;
  final String name;
  final int duration;
  SongEntity({
    required this.id,
    required this.name,
    required this.duration,
  });
}
