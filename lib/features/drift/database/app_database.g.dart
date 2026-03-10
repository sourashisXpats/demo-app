// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ArtistTable extends Artist with TableInfo<$ArtistTable, ArtistEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ArtistTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
      'age', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _musicStyleMeta =
      const VerificationMeta('musicStyle');
  @override
  late final GeneratedColumn<String> musicStyle = GeneratedColumn<String>(
      'music_style', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, name, age, musicStyle];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'artist';
  @override
  VerificationContext validateIntegrity(Insertable<ArtistEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('age')) {
      context.handle(
          _ageMeta, age.isAcceptableOrUnknown(data['age']!, _ageMeta));
    }
    if (data.containsKey('music_style')) {
      context.handle(
          _musicStyleMeta,
          musicStyle.isAcceptableOrUnknown(
              data['music_style']!, _musicStyleMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ArtistEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ArtistEntity.new(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name']),
      age: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}age']),
      musicStyle: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}music_style']),
    );
  }

  @override
  $ArtistTable createAlias(String alias) {
    return $ArtistTable(attachedDatabase, alias);
  }
}

class ArtistCompanion extends UpdateCompanion<ArtistEntity> {
  final Value<int> id;
  final Value<String?> name;
  final Value<int?> age;
  final Value<String?> musicStyle;
  const ArtistCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.age = const Value.absent(),
    this.musicStyle = const Value.absent(),
  });
  ArtistCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.age = const Value.absent(),
    this.musicStyle = const Value.absent(),
  });
  static Insertable<ArtistEntity> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? age,
    Expression<String>? musicStyle,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (age != null) 'age': age,
      if (musicStyle != null) 'music_style': musicStyle,
    });
  }

  ArtistCompanion copyWith(
      {Value<int>? id,
      Value<String?>? name,
      Value<int?>? age,
      Value<String?>? musicStyle}) {
    return ArtistCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      musicStyle: musicStyle ?? this.musicStyle,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (musicStyle.present) {
      map['music_style'] = Variable<String>(musicStyle.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ArtistCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('age: $age, ')
          ..write('musicStyle: $musicStyle')
          ..write(')'))
        .toString();
  }
}

class $SongTable extends Song with TableInfo<$SongTable, SongEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SongTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _durationMeta =
      const VerificationMeta('duration');
  @override
  late final GeneratedColumn<int> duration = GeneratedColumn<int>(
      'duration', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name, duration];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'song';
  @override
  VerificationContext validateIntegrity(Insertable<SongEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('duration')) {
      context.handle(_durationMeta,
          duration.isAcceptableOrUnknown(data['duration']!, _durationMeta));
    } else if (isInserting) {
      context.missing(_durationMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SongEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SongEntity.new(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      duration: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration'])!,
    );
  }

  @override
  $SongTable createAlias(String alias) {
    return $SongTable(attachedDatabase, alias);
  }
}

class SongCompanion extends UpdateCompanion<SongEntity> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> duration;
  const SongCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.duration = const Value.absent(),
  });
  SongCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int duration,
  })  : name = Value(name),
        duration = Value(duration);
  static Insertable<SongEntity> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? duration,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (duration != null) 'duration': duration,
    });
  }

  SongCompanion copyWith(
      {Value<int>? id, Value<String>? name, Value<int>? duration}) {
    return SongCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      duration: duration ?? this.duration,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (duration.present) {
      map['duration'] = Variable<int>(duration.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SongCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('duration: $duration')
          ..write(')'))
        .toString();
  }
}

class $PlaylistTable extends Playlist
    with TableInfo<$PlaylistTable, PlaylistEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaylistTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _numberOfSongsMeta =
      const VerificationMeta('numberOfSongs');
  @override
  late final GeneratedColumn<int> numberOfSongs = GeneratedColumn<int>(
      'number_of_songs', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name, numberOfSongs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'playlist';
  @override
  VerificationContext validateIntegrity(Insertable<PlaylistEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('number_of_songs')) {
      context.handle(
          _numberOfSongsMeta,
          numberOfSongs.isAcceptableOrUnknown(
              data['number_of_songs']!, _numberOfSongsMeta));
    } else if (isInserting) {
      context.missing(_numberOfSongsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlaylistEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaylistEntity.new(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      numberOfSongs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}number_of_songs'])!,
    );
  }

  @override
  $PlaylistTable createAlias(String alias) {
    return $PlaylistTable(attachedDatabase, alias);
  }
}

class PlaylistCompanion extends UpdateCompanion<PlaylistEntity> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> numberOfSongs;
  const PlaylistCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.numberOfSongs = const Value.absent(),
  });
  PlaylistCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int numberOfSongs,
  })  : name = Value(name),
        numberOfSongs = Value(numberOfSongs);
  static Insertable<PlaylistEntity> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? numberOfSongs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (numberOfSongs != null) 'number_of_songs': numberOfSongs,
    });
  }

  PlaylistCompanion copyWith(
      {Value<int>? id, Value<String>? name, Value<int>? numberOfSongs}) {
    return PlaylistCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      numberOfSongs: numberOfSongs ?? this.numberOfSongs,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (numberOfSongs.present) {
      map['number_of_songs'] = Variable<int>(numberOfSongs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('numberOfSongs: $numberOfSongs')
          ..write(')'))
        .toString();
  }
}

class $UserTable extends User with TableInfo<$UserTable, UserEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _musicStyleMeta =
      const VerificationMeta('musicStyle');
  @override
  late final GeneratedColumn<String> musicStyle = GeneratedColumn<String>(
      'music_style', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _favouriteSongNameMeta =
      const VerificationMeta('favouriteSongName');
  @override
  late final GeneratedColumn<String> favouriteSongName =
      GeneratedColumn<String>('favourite_song_name', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, musicStyle, favouriteSongName];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user';
  @override
  VerificationContext validateIntegrity(Insertable<UserEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('music_style')) {
      context.handle(
          _musicStyleMeta,
          musicStyle.isAcceptableOrUnknown(
              data['music_style']!, _musicStyleMeta));
    } else if (isInserting) {
      context.missing(_musicStyleMeta);
    }
    if (data.containsKey('favourite_song_name')) {
      context.handle(
          _favouriteSongNameMeta,
          favouriteSongName.isAcceptableOrUnknown(
              data['favourite_song_name']!, _favouriteSongNameMeta));
    } else if (isInserting) {
      context.missing(_favouriteSongNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserEntity.new(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      musicStyle: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}music_style'])!,
      favouriteSongName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}favourite_song_name'])!,
    );
  }

  @override
  $UserTable createAlias(String alias) {
    return $UserTable(attachedDatabase, alias);
  }
}

class UserCompanion extends UpdateCompanion<UserEntity> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> musicStyle;
  final Value<String> favouriteSongName;
  const UserCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.musicStyle = const Value.absent(),
    this.favouriteSongName = const Value.absent(),
  });
  UserCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String musicStyle,
    required String favouriteSongName,
  })  : name = Value(name),
        musicStyle = Value(musicStyle),
        favouriteSongName = Value(favouriteSongName);
  static Insertable<UserEntity> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? musicStyle,
    Expression<String>? favouriteSongName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (musicStyle != null) 'music_style': musicStyle,
      if (favouriteSongName != null) 'favourite_song_name': favouriteSongName,
    });
  }

  UserCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? musicStyle,
      Value<String>? favouriteSongName}) {
    return UserCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      musicStyle: musicStyle ?? this.musicStyle,
      favouriteSongName: favouriteSongName ?? this.favouriteSongName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (musicStyle.present) {
      map['music_style'] = Variable<String>(musicStyle.value);
    }
    if (favouriteSongName.present) {
      map['favourite_song_name'] = Variable<String>(favouriteSongName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('musicStyle: $musicStyle, ')
          ..write('favouriteSongName: $favouriteSongName')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ArtistTable artist = $ArtistTable(this);
  late final $SongTable song = $SongTable(this);
  late final $PlaylistTable playlist = $PlaylistTable(this);
  late final $UserTable user = $UserTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [artist, song, playlist, user];
}

typedef $$ArtistTableCreateCompanionBuilder = ArtistCompanion Function({
  Value<int> id,
  Value<String?> name,
  Value<int?> age,
  Value<String?> musicStyle,
});
typedef $$ArtistTableUpdateCompanionBuilder = ArtistCompanion Function({
  Value<int> id,
  Value<String?> name,
  Value<int?> age,
  Value<String?> musicStyle,
});

class $$ArtistTableFilterComposer
    extends Composer<_$AppDatabase, $ArtistTable> {
  $$ArtistTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get age => $composableBuilder(
      column: $table.age, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get musicStyle => $composableBuilder(
      column: $table.musicStyle, builder: (column) => ColumnFilters(column));
}

class $$ArtistTableOrderingComposer
    extends Composer<_$AppDatabase, $ArtistTable> {
  $$ArtistTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get age => $composableBuilder(
      column: $table.age, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get musicStyle => $composableBuilder(
      column: $table.musicStyle, builder: (column) => ColumnOrderings(column));
}

class $$ArtistTableAnnotationComposer
    extends Composer<_$AppDatabase, $ArtistTable> {
  $$ArtistTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<String> get musicStyle => $composableBuilder(
      column: $table.musicStyle, builder: (column) => column);
}

class $$ArtistTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ArtistTable,
    ArtistEntity,
    $$ArtistTableFilterComposer,
    $$ArtistTableOrderingComposer,
    $$ArtistTableAnnotationComposer,
    $$ArtistTableCreateCompanionBuilder,
    $$ArtistTableUpdateCompanionBuilder,
    (ArtistEntity, BaseReferences<_$AppDatabase, $ArtistTable, ArtistEntity>),
    ArtistEntity,
    PrefetchHooks Function()> {
  $$ArtistTableTableManager(_$AppDatabase db, $ArtistTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ArtistTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ArtistTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ArtistTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<int?> age = const Value.absent(),
            Value<String?> musicStyle = const Value.absent(),
          }) =>
              ArtistCompanion(
            id: id,
            name: name,
            age: age,
            musicStyle: musicStyle,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<int?> age = const Value.absent(),
            Value<String?> musicStyle = const Value.absent(),
          }) =>
              ArtistCompanion.insert(
            id: id,
            name: name,
            age: age,
            musicStyle: musicStyle,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ArtistTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ArtistTable,
    ArtistEntity,
    $$ArtistTableFilterComposer,
    $$ArtistTableOrderingComposer,
    $$ArtistTableAnnotationComposer,
    $$ArtistTableCreateCompanionBuilder,
    $$ArtistTableUpdateCompanionBuilder,
    (ArtistEntity, BaseReferences<_$AppDatabase, $ArtistTable, ArtistEntity>),
    ArtistEntity,
    PrefetchHooks Function()>;
typedef $$SongTableCreateCompanionBuilder = SongCompanion Function({
  Value<int> id,
  required String name,
  required int duration,
});
typedef $$SongTableUpdateCompanionBuilder = SongCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int> duration,
});

class $$SongTableFilterComposer extends Composer<_$AppDatabase, $SongTable> {
  $$SongTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get duration => $composableBuilder(
      column: $table.duration, builder: (column) => ColumnFilters(column));
}

class $$SongTableOrderingComposer extends Composer<_$AppDatabase, $SongTable> {
  $$SongTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get duration => $composableBuilder(
      column: $table.duration, builder: (column) => ColumnOrderings(column));
}

class $$SongTableAnnotationComposer
    extends Composer<_$AppDatabase, $SongTable> {
  $$SongTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get duration =>
      $composableBuilder(column: $table.duration, builder: (column) => column);
}

class $$SongTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SongTable,
    SongEntity,
    $$SongTableFilterComposer,
    $$SongTableOrderingComposer,
    $$SongTableAnnotationComposer,
    $$SongTableCreateCompanionBuilder,
    $$SongTableUpdateCompanionBuilder,
    (SongEntity, BaseReferences<_$AppDatabase, $SongTable, SongEntity>),
    SongEntity,
    PrefetchHooks Function()> {
  $$SongTableTableManager(_$AppDatabase db, $SongTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SongTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SongTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SongTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> duration = const Value.absent(),
          }) =>
              SongCompanion(
            id: id,
            name: name,
            duration: duration,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required int duration,
          }) =>
              SongCompanion.insert(
            id: id,
            name: name,
            duration: duration,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SongTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SongTable,
    SongEntity,
    $$SongTableFilterComposer,
    $$SongTableOrderingComposer,
    $$SongTableAnnotationComposer,
    $$SongTableCreateCompanionBuilder,
    $$SongTableUpdateCompanionBuilder,
    (SongEntity, BaseReferences<_$AppDatabase, $SongTable, SongEntity>),
    SongEntity,
    PrefetchHooks Function()>;
typedef $$PlaylistTableCreateCompanionBuilder = PlaylistCompanion Function({
  Value<int> id,
  required String name,
  required int numberOfSongs,
});
typedef $$PlaylistTableUpdateCompanionBuilder = PlaylistCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int> numberOfSongs,
});

class $$PlaylistTableFilterComposer
    extends Composer<_$AppDatabase, $PlaylistTable> {
  $$PlaylistTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get numberOfSongs => $composableBuilder(
      column: $table.numberOfSongs, builder: (column) => ColumnFilters(column));
}

class $$PlaylistTableOrderingComposer
    extends Composer<_$AppDatabase, $PlaylistTable> {
  $$PlaylistTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get numberOfSongs => $composableBuilder(
      column: $table.numberOfSongs,
      builder: (column) => ColumnOrderings(column));
}

class $$PlaylistTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlaylistTable> {
  $$PlaylistTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get numberOfSongs => $composableBuilder(
      column: $table.numberOfSongs, builder: (column) => column);
}

class $$PlaylistTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PlaylistTable,
    PlaylistEntity,
    $$PlaylistTableFilterComposer,
    $$PlaylistTableOrderingComposer,
    $$PlaylistTableAnnotationComposer,
    $$PlaylistTableCreateCompanionBuilder,
    $$PlaylistTableUpdateCompanionBuilder,
    (
      PlaylistEntity,
      BaseReferences<_$AppDatabase, $PlaylistTable, PlaylistEntity>
    ),
    PlaylistEntity,
    PrefetchHooks Function()> {
  $$PlaylistTableTableManager(_$AppDatabase db, $PlaylistTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlaylistTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlaylistTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlaylistTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> numberOfSongs = const Value.absent(),
          }) =>
              PlaylistCompanion(
            id: id,
            name: name,
            numberOfSongs: numberOfSongs,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required int numberOfSongs,
          }) =>
              PlaylistCompanion.insert(
            id: id,
            name: name,
            numberOfSongs: numberOfSongs,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PlaylistTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PlaylistTable,
    PlaylistEntity,
    $$PlaylistTableFilterComposer,
    $$PlaylistTableOrderingComposer,
    $$PlaylistTableAnnotationComposer,
    $$PlaylistTableCreateCompanionBuilder,
    $$PlaylistTableUpdateCompanionBuilder,
    (
      PlaylistEntity,
      BaseReferences<_$AppDatabase, $PlaylistTable, PlaylistEntity>
    ),
    PlaylistEntity,
    PrefetchHooks Function()>;
typedef $$UserTableCreateCompanionBuilder = UserCompanion Function({
  Value<int> id,
  required String name,
  required String musicStyle,
  required String favouriteSongName,
});
typedef $$UserTableUpdateCompanionBuilder = UserCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> musicStyle,
  Value<String> favouriteSongName,
});

class $$UserTableFilterComposer extends Composer<_$AppDatabase, $UserTable> {
  $$UserTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get musicStyle => $composableBuilder(
      column: $table.musicStyle, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get favouriteSongName => $composableBuilder(
      column: $table.favouriteSongName,
      builder: (column) => ColumnFilters(column));
}

class $$UserTableOrderingComposer extends Composer<_$AppDatabase, $UserTable> {
  $$UserTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get musicStyle => $composableBuilder(
      column: $table.musicStyle, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get favouriteSongName => $composableBuilder(
      column: $table.favouriteSongName,
      builder: (column) => ColumnOrderings(column));
}

class $$UserTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserTable> {
  $$UserTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get musicStyle => $composableBuilder(
      column: $table.musicStyle, builder: (column) => column);

  GeneratedColumn<String> get favouriteSongName => $composableBuilder(
      column: $table.favouriteSongName, builder: (column) => column);
}

class $$UserTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserTable,
    UserEntity,
    $$UserTableFilterComposer,
    $$UserTableOrderingComposer,
    $$UserTableAnnotationComposer,
    $$UserTableCreateCompanionBuilder,
    $$UserTableUpdateCompanionBuilder,
    (UserEntity, BaseReferences<_$AppDatabase, $UserTable, UserEntity>),
    UserEntity,
    PrefetchHooks Function()> {
  $$UserTableTableManager(_$AppDatabase db, $UserTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> musicStyle = const Value.absent(),
            Value<String> favouriteSongName = const Value.absent(),
          }) =>
              UserCompanion(
            id: id,
            name: name,
            musicStyle: musicStyle,
            favouriteSongName: favouriteSongName,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String musicStyle,
            required String favouriteSongName,
          }) =>
              UserCompanion.insert(
            id: id,
            name: name,
            musicStyle: musicStyle,
            favouriteSongName: favouriteSongName,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UserTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserTable,
    UserEntity,
    $$UserTableFilterComposer,
    $$UserTableOrderingComposer,
    $$UserTableAnnotationComposer,
    $$UserTableCreateCompanionBuilder,
    $$UserTableUpdateCompanionBuilder,
    (UserEntity, BaseReferences<_$AppDatabase, $UserTable, UserEntity>),
    UserEntity,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ArtistTableTableManager get artist =>
      $$ArtistTableTableManager(_db, _db.artist);
  $$SongTableTableManager get song => $$SongTableTableManager(_db, _db.song);
  $$PlaylistTableTableManager get playlist =>
      $$PlaylistTableTableManager(_db, _db.playlist);
  $$UserTableTableManager get user => $$UserTableTableManager(_db, _db.user);
}
