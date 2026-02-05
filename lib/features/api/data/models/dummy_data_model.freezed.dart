// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dummy_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DummyDataModel {
  @JsonKey(name: "user_id")
  int? get userId;
  @JsonKey(name: "id")
  int? get id;
  @JsonKey(name: "title")
  String? get title;
  @JsonKey(name: "body")
  String? get body;

  /// Create a copy of DummyDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DummyDataModelCopyWith<DummyDataModel> get copyWith =>
      _$DummyDataModelCopyWithImpl<DummyDataModel>(
          this as DummyDataModel, _$identity);

  /// Serializes this DummyDataModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DummyDataModel &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.body, body) || other.body == body));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId, id, title, body);

  @override
  String toString() {
    return 'DummyDataModel(userId: $userId, id: $id, title: $title, body: $body)';
  }
}

/// @nodoc
abstract mixin class $DummyDataModelCopyWith<$Res> {
  factory $DummyDataModelCopyWith(
          DummyDataModel value, $Res Function(DummyDataModel) _then) =
      _$DummyDataModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "user_id") int? userId,
      @JsonKey(name: "id") int? id,
      @JsonKey(name: "title") String? title,
      @JsonKey(name: "body") String? body});
}

/// @nodoc
class _$DummyDataModelCopyWithImpl<$Res>
    implements $DummyDataModelCopyWith<$Res> {
  _$DummyDataModelCopyWithImpl(this._self, this._then);

  final DummyDataModel _self;
  final $Res Function(DummyDataModel) _then;

  /// Create a copy of DummyDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? id = freezed,
    Object? title = freezed,
    Object? body = freezed,
  }) {
    return _then(_self.copyWith(
      userId: freezed == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      body: freezed == body
          ? _self.body
          : body // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [DummyDataModel].
extension DummyDataModelPatterns on DummyDataModel {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_DummyDataModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DummyDataModel() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_DummyDataModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DummyDataModel():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_DummyDataModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DummyDataModel() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: "user_id") int? userId,
            @JsonKey(name: "id") int? id,
            @JsonKey(name: "title") String? title,
            @JsonKey(name: "body") String? body)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DummyDataModel() when $default != null:
        return $default(_that.userId, _that.id, _that.title, _that.body);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: "user_id") int? userId,
            @JsonKey(name: "id") int? id,
            @JsonKey(name: "title") String? title,
            @JsonKey(name: "body") String? body)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DummyDataModel():
        return $default(_that.userId, _that.id, _that.title, _that.body);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            @JsonKey(name: "user_id") int? userId,
            @JsonKey(name: "id") int? id,
            @JsonKey(name: "title") String? title,
            @JsonKey(name: "body") String? body)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DummyDataModel() when $default != null:
        return $default(_that.userId, _that.id, _that.title, _that.body);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _DummyDataModel implements DummyDataModel {
  const _DummyDataModel(
      {@JsonKey(name: "user_id") this.userId,
      @JsonKey(name: "id") this.id,
      @JsonKey(name: "title") this.title,
      @JsonKey(name: "body") this.body});
  factory _DummyDataModel.fromJson(Map<String, dynamic> json) =>
      _$DummyDataModelFromJson(json);

  @override
  @JsonKey(name: "user_id")
  final int? userId;
  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "title")
  final String? title;
  @override
  @JsonKey(name: "body")
  final String? body;

  /// Create a copy of DummyDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DummyDataModelCopyWith<_DummyDataModel> get copyWith =>
      __$DummyDataModelCopyWithImpl<_DummyDataModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DummyDataModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DummyDataModel &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.body, body) || other.body == body));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId, id, title, body);

  @override
  String toString() {
    return 'DummyDataModel(userId: $userId, id: $id, title: $title, body: $body)';
  }
}

/// @nodoc
abstract mixin class _$DummyDataModelCopyWith<$Res>
    implements $DummyDataModelCopyWith<$Res> {
  factory _$DummyDataModelCopyWith(
          _DummyDataModel value, $Res Function(_DummyDataModel) _then) =
      __$DummyDataModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "user_id") int? userId,
      @JsonKey(name: "id") int? id,
      @JsonKey(name: "title") String? title,
      @JsonKey(name: "body") String? body});
}

/// @nodoc
class __$DummyDataModelCopyWithImpl<$Res>
    implements _$DummyDataModelCopyWith<$Res> {
  __$DummyDataModelCopyWithImpl(this._self, this._then);

  final _DummyDataModel _self;
  final $Res Function(_DummyDataModel) _then;

  /// Create a copy of DummyDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = freezed,
    Object? id = freezed,
    Object? title = freezed,
    Object? body = freezed,
  }) {
    return _then(_DummyDataModel(
      userId: freezed == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      body: freezed == body
          ? _self.body
          : body // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
