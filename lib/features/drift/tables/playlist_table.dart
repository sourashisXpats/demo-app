import 'package:drift/drift.dart';

@UseRowClass(PlaylistEntity)
class Playlist extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  IntColumn get numberOfSongs => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class PlaylistEntity {
  final int id;
  final String name;
  final int numberOfSongs;
  PlaylistEntity({
    required this.id,
    required this.name,
    required this.numberOfSongs,
  });
}
