// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'projects_response_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectsResponseDataModel {
  @JsonKey(name: "id")
  int? get id;
  @JsonKey(name: "projectName")
  String? get projectName;
  @JsonKey(name: "icon")
  String? get icon;
  @JsonKey(name: "iconColor")
  String? get iconColor;
  @JsonKey(name: "price")
  int? get price;
  @JsonKey(name: "statusList")
  List<StatusList>? get statusList;
  @JsonKey(name: "invoices")
  List<Invoice>? get invoices;

  /// Create a copy of ProjectsResponseDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectsResponseDataModelCopyWith<ProjectsResponseDataModel> get copyWith =>
      _$ProjectsResponseDataModelCopyWithImpl<ProjectsResponseDataModel>(
          this as ProjectsResponseDataModel, _$identity);

  /// Serializes this ProjectsResponseDataModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectsResponseDataModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.iconColor, iconColor) ||
                other.iconColor == iconColor) &&
            (identical(other.price, price) || other.price == price) &&
            const DeepCollectionEquality()
                .equals(other.statusList, statusList) &&
            const DeepCollectionEquality().equals(other.invoices, invoices));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      projectName,
      icon,
      iconColor,
      price,
      const DeepCollectionEquality().hash(statusList),
      const DeepCollectionEquality().hash(invoices));

  @override
  String toString() {
    return 'ProjectsResponseDataModel(id: $id, projectName: $projectName, icon: $icon, iconColor: $iconColor, price: $price, statusList: $statusList, invoices: $invoices)';
  }
}

/// @nodoc
abstract mixin class $ProjectsResponseDataModelCopyWith<$Res> {
  factory $ProjectsResponseDataModelCopyWith(ProjectsResponseDataModel value,
          $Res Function(ProjectsResponseDataModel) _then) =
      _$ProjectsResponseDataModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "projectName") String? projectName,
      @JsonKey(name: "icon") String? icon,
      @JsonKey(name: "iconColor") String? iconColor,
      @JsonKey(name: "price") int? price,
      @JsonKey(name: "statusList") List<StatusList>? statusList,
      @JsonKey(name: "invoices") List<Invoice>? invoices});
}

/// @nodoc
class _$ProjectsResponseDataModelCopyWithImpl<$Res>
    implements $ProjectsResponseDataModelCopyWith<$Res> {
  _$ProjectsResponseDataModelCopyWithImpl(this._self, this._then);

  final ProjectsResponseDataModel _self;
  final $Res Function(ProjectsResponseDataModel) _then;

  /// Create a copy of ProjectsResponseDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? projectName = freezed,
    Object? icon = freezed,
    Object? iconColor = freezed,
    Object? price = freezed,
    Object? statusList = freezed,
    Object? invoices = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      projectName: freezed == projectName
          ? _self.projectName
          : projectName // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      iconColor: freezed == iconColor
          ? _self.iconColor
          : iconColor // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as int?,
      statusList: freezed == statusList
          ? _self.statusList
          : statusList // ignore: cast_nullable_to_non_nullable
              as List<StatusList>?,
      invoices: freezed == invoices
          ? _self.invoices
          : invoices // ignore: cast_nullable_to_non_nullable
              as List<Invoice>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ProjectsResponseDataModel].
extension ProjectsResponseDataModelPatterns on ProjectsResponseDataModel {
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
    TResult Function(_ProjectsResponseDataModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectsResponseDataModel() when $default != null:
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
    TResult Function(_ProjectsResponseDataModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectsResponseDataModel():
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
    TResult? Function(_ProjectsResponseDataModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectsResponseDataModel() when $default != null:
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
            @JsonKey(name: "id") int? id,
            @JsonKey(name: "projectName") String? projectName,
            @JsonKey(name: "icon") String? icon,
            @JsonKey(name: "iconColor") String? iconColor,
            @JsonKey(name: "price") int? price,
            @JsonKey(name: "statusList") List<StatusList>? statusList,
            @JsonKey(name: "invoices") List<Invoice>? invoices)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectsResponseDataModel() when $default != null:
        return $default(_that.id, _that.projectName, _that.icon,
            _that.iconColor, _that.price, _that.statusList, _that.invoices);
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
            @JsonKey(name: "id") int? id,
            @JsonKey(name: "projectName") String? projectName,
            @JsonKey(name: "icon") String? icon,
            @JsonKey(name: "iconColor") String? iconColor,
            @JsonKey(name: "price") int? price,
            @JsonKey(name: "statusList") List<StatusList>? statusList,
            @JsonKey(name: "invoices") List<Invoice>? invoices)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectsResponseDataModel():
        return $default(_that.id, _that.projectName, _that.icon,
            _that.iconColor, _that.price, _that.statusList, _that.invoices);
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
            @JsonKey(name: "id") int? id,
            @JsonKey(name: "projectName") String? projectName,
            @JsonKey(name: "icon") String? icon,
            @JsonKey(name: "iconColor") String? iconColor,
            @JsonKey(name: "price") int? price,
            @JsonKey(name: "statusList") List<StatusList>? statusList,
            @JsonKey(name: "invoices") List<Invoice>? invoices)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectsResponseDataModel() when $default != null:
        return $default(_that.id, _that.projectName, _that.icon,
            _that.iconColor, _that.price, _that.statusList, _that.invoices);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ProjectsResponseDataModel implements ProjectsResponseDataModel {
  const _ProjectsResponseDataModel(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "projectName") this.projectName,
      @JsonKey(name: "icon") this.icon,
      @JsonKey(name: "iconColor") this.iconColor,
      @JsonKey(name: "price") this.price,
      @JsonKey(name: "statusList") final List<StatusList>? statusList,
      @JsonKey(name: "invoices") final List<Invoice>? invoices})
      : _statusList = statusList,
        _invoices = invoices;
  factory _ProjectsResponseDataModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectsResponseDataModelFromJson(json);

  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "projectName")
  final String? projectName;
  @override
  @JsonKey(name: "icon")
  final String? icon;
  @override
  @JsonKey(name: "iconColor")
  final String? iconColor;
  @override
  @JsonKey(name: "price")
  final int? price;
  final List<StatusList>? _statusList;
  @override
  @JsonKey(name: "statusList")
  List<StatusList>? get statusList {
    final value = _statusList;
    if (value == null) return null;
    if (_statusList is EqualUnmodifiableListView) return _statusList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<Invoice>? _invoices;
  @override
  @JsonKey(name: "invoices")
  List<Invoice>? get invoices {
    final value = _invoices;
    if (value == null) return null;
    if (_invoices is EqualUnmodifiableListView) return _invoices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of ProjectsResponseDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectsResponseDataModelCopyWith<_ProjectsResponseDataModel>
      get copyWith =>
          __$ProjectsResponseDataModelCopyWithImpl<_ProjectsResponseDataModel>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ProjectsResponseDataModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectsResponseDataModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.iconColor, iconColor) ||
                other.iconColor == iconColor) &&
            (identical(other.price, price) || other.price == price) &&
            const DeepCollectionEquality()
                .equals(other._statusList, _statusList) &&
            const DeepCollectionEquality().equals(other._invoices, _invoices));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      projectName,
      icon,
      iconColor,
      price,
      const DeepCollectionEquality().hash(_statusList),
      const DeepCollectionEquality().hash(_invoices));

  @override
  String toString() {
    return 'ProjectsResponseDataModel(id: $id, projectName: $projectName, icon: $icon, iconColor: $iconColor, price: $price, statusList: $statusList, invoices: $invoices)';
  }
}

/// @nodoc
abstract mixin class _$ProjectsResponseDataModelCopyWith<$Res>
    implements $ProjectsResponseDataModelCopyWith<$Res> {
  factory _$ProjectsResponseDataModelCopyWith(_ProjectsResponseDataModel value,
          $Res Function(_ProjectsResponseDataModel) _then) =
      __$ProjectsResponseDataModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "projectName") String? projectName,
      @JsonKey(name: "icon") String? icon,
      @JsonKey(name: "iconColor") String? iconColor,
      @JsonKey(name: "price") int? price,
      @JsonKey(name: "statusList") List<StatusList>? statusList,
      @JsonKey(name: "invoices") List<Invoice>? invoices});
}

/// @nodoc
class __$ProjectsResponseDataModelCopyWithImpl<$Res>
    implements _$ProjectsResponseDataModelCopyWith<$Res> {
  __$ProjectsResponseDataModelCopyWithImpl(this._self, this._then);

  final _ProjectsResponseDataModel _self;
  final $Res Function(_ProjectsResponseDataModel) _then;

  /// Create a copy of ProjectsResponseDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? projectName = freezed,
    Object? icon = freezed,
    Object? iconColor = freezed,
    Object? price = freezed,
    Object? statusList = freezed,
    Object? invoices = freezed,
  }) {
    return _then(_ProjectsResponseDataModel(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      projectName: freezed == projectName
          ? _self.projectName
          : projectName // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      iconColor: freezed == iconColor
          ? _self.iconColor
          : iconColor // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as int?,
      statusList: freezed == statusList
          ? _self._statusList
          : statusList // ignore: cast_nullable_to_non_nullable
              as List<StatusList>?,
      invoices: freezed == invoices
          ? _self._invoices
          : invoices // ignore: cast_nullable_to_non_nullable
              as List<Invoice>?,
    ));
  }
}

/// @nodoc
mixin _$Invoice {
  @JsonKey(name: "invoiceNumber")
  String? get invoiceNumber;
  @JsonKey(name: "dueDate")
  String? get dueDate;
  @JsonKey(name: "amount")
  int? get amount;
  @JsonKey(name: "status")
  String? get status;
  @JsonKey(name: "statusColor")
  String? get statusColor;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InvoiceCopyWith<Invoice> get copyWith =>
      _$InvoiceCopyWithImpl<Invoice>(this as Invoice, _$identity);

  /// Serializes this Invoice to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Invoice &&
            (identical(other.invoiceNumber, invoiceNumber) ||
                other.invoiceNumber == invoiceNumber) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.statusColor, statusColor) ||
                other.statusColor == statusColor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, invoiceNumber, dueDate, amount, status, statusColor);

  @override
  String toString() {
    return 'Invoice(invoiceNumber: $invoiceNumber, dueDate: $dueDate, amount: $amount, status: $status, statusColor: $statusColor)';
  }
}

/// @nodoc
abstract mixin class $InvoiceCopyWith<$Res> {
  factory $InvoiceCopyWith(Invoice value, $Res Function(Invoice) _then) =
      _$InvoiceCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "invoiceNumber") String? invoiceNumber,
      @JsonKey(name: "dueDate") String? dueDate,
      @JsonKey(name: "amount") int? amount,
      @JsonKey(name: "status") String? status,
      @JsonKey(name: "statusColor") String? statusColor});
}

/// @nodoc
class _$InvoiceCopyWithImpl<$Res> implements $InvoiceCopyWith<$Res> {
  _$InvoiceCopyWithImpl(this._self, this._then);

  final Invoice _self;
  final $Res Function(Invoice) _then;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? invoiceNumber = freezed,
    Object? dueDate = freezed,
    Object? amount = freezed,
    Object? status = freezed,
    Object? statusColor = freezed,
  }) {
    return _then(_self.copyWith(
      invoiceNumber: freezed == invoiceNumber
          ? _self.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      dueDate: freezed == dueDate
          ? _self.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      statusColor: freezed == statusColor
          ? _self.statusColor
          : statusColor // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Invoice].
extension InvoicePatterns on Invoice {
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
    TResult Function(_Invoice value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Invoice() when $default != null:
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
    TResult Function(_Invoice value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Invoice():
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
    TResult? Function(_Invoice value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Invoice() when $default != null:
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
            @JsonKey(name: "invoiceNumber") String? invoiceNumber,
            @JsonKey(name: "dueDate") String? dueDate,
            @JsonKey(name: "amount") int? amount,
            @JsonKey(name: "status") String? status,
            @JsonKey(name: "statusColor") String? statusColor)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Invoice() when $default != null:
        return $default(_that.invoiceNumber, _that.dueDate, _that.amount,
            _that.status, _that.statusColor);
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
            @JsonKey(name: "invoiceNumber") String? invoiceNumber,
            @JsonKey(name: "dueDate") String? dueDate,
            @JsonKey(name: "amount") int? amount,
            @JsonKey(name: "status") String? status,
            @JsonKey(name: "statusColor") String? statusColor)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Invoice():
        return $default(_that.invoiceNumber, _that.dueDate, _that.amount,
            _that.status, _that.statusColor);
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
            @JsonKey(name: "invoiceNumber") String? invoiceNumber,
            @JsonKey(name: "dueDate") String? dueDate,
            @JsonKey(name: "amount") int? amount,
            @JsonKey(name: "status") String? status,
            @JsonKey(name: "statusColor") String? statusColor)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Invoice() when $default != null:
        return $default(_that.invoiceNumber, _that.dueDate, _that.amount,
            _that.status, _that.statusColor);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Invoice implements Invoice {
  const _Invoice(
      {@JsonKey(name: "invoiceNumber") this.invoiceNumber,
      @JsonKey(name: "dueDate") this.dueDate,
      @JsonKey(name: "amount") this.amount,
      @JsonKey(name: "status") this.status,
      @JsonKey(name: "statusColor") this.statusColor});
  factory _Invoice.fromJson(Map<String, dynamic> json) =>
      _$InvoiceFromJson(json);

  @override
  @JsonKey(name: "invoiceNumber")
  final String? invoiceNumber;
  @override
  @JsonKey(name: "dueDate")
  final String? dueDate;
  @override
  @JsonKey(name: "amount")
  final int? amount;
  @override
  @JsonKey(name: "status")
  final String? status;
  @override
  @JsonKey(name: "statusColor")
  final String? statusColor;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InvoiceCopyWith<_Invoice> get copyWith =>
      __$InvoiceCopyWithImpl<_Invoice>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$InvoiceToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Invoice &&
            (identical(other.invoiceNumber, invoiceNumber) ||
                other.invoiceNumber == invoiceNumber) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.statusColor, statusColor) ||
                other.statusColor == statusColor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, invoiceNumber, dueDate, amount, status, statusColor);

  @override
  String toString() {
    return 'Invoice(invoiceNumber: $invoiceNumber, dueDate: $dueDate, amount: $amount, status: $status, statusColor: $statusColor)';
  }
}

/// @nodoc
abstract mixin class _$InvoiceCopyWith<$Res> implements $InvoiceCopyWith<$Res> {
  factory _$InvoiceCopyWith(_Invoice value, $Res Function(_Invoice) _then) =
      __$InvoiceCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "invoiceNumber") String? invoiceNumber,
      @JsonKey(name: "dueDate") String? dueDate,
      @JsonKey(name: "amount") int? amount,
      @JsonKey(name: "status") String? status,
      @JsonKey(name: "statusColor") String? statusColor});
}

/// @nodoc
class __$InvoiceCopyWithImpl<$Res> implements _$InvoiceCopyWith<$Res> {
  __$InvoiceCopyWithImpl(this._self, this._then);

  final _Invoice _self;
  final $Res Function(_Invoice) _then;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? invoiceNumber = freezed,
    Object? dueDate = freezed,
    Object? amount = freezed,
    Object? status = freezed,
    Object? statusColor = freezed,
  }) {
    return _then(_Invoice(
      invoiceNumber: freezed == invoiceNumber
          ? _self.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      dueDate: freezed == dueDate
          ? _self.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      statusColor: freezed == statusColor
          ? _self.statusColor
          : statusColor // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$StatusList {
  @JsonKey(name: "status")
  String? get status;
  @JsonKey(name: "color")
  String? get color;

  /// Create a copy of StatusList
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StatusListCopyWith<StatusList> get copyWith =>
      _$StatusListCopyWithImpl<StatusList>(this as StatusList, _$identity);

  /// Serializes this StatusList to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StatusList &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.color, color) || other.color == color));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, color);

  @override
  String toString() {
    return 'StatusList(status: $status, color: $color)';
  }
}

/// @nodoc
abstract mixin class $StatusListCopyWith<$Res> {
  factory $StatusListCopyWith(
          StatusList value, $Res Function(StatusList) _then) =
      _$StatusListCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "status") String? status,
      @JsonKey(name: "color") String? color});
}

/// @nodoc
class _$StatusListCopyWithImpl<$Res> implements $StatusListCopyWith<$Res> {
  _$StatusListCopyWithImpl(this._self, this._then);

  final StatusList _self;
  final $Res Function(StatusList) _then;

  /// Create a copy of StatusList
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? color = freezed,
  }) {
    return _then(_self.copyWith(
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [StatusList].
extension StatusListPatterns on StatusList {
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
    TResult Function(_StatusList value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatusList() when $default != null:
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
    TResult Function(_StatusList value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatusList():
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
    TResult? Function(_StatusList value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatusList() when $default != null:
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
    TResult Function(@JsonKey(name: "status") String? status,
            @JsonKey(name: "color") String? color)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatusList() when $default != null:
        return $default(_that.status, _that.color);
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
    TResult Function(@JsonKey(name: "status") String? status,
            @JsonKey(name: "color") String? color)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatusList():
        return $default(_that.status, _that.color);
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
    TResult? Function(@JsonKey(name: "status") String? status,
            @JsonKey(name: "color") String? color)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatusList() when $default != null:
        return $default(_that.status, _that.color);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _StatusList implements StatusList {
  const _StatusList(
      {@JsonKey(name: "status") this.status,
      @JsonKey(name: "color") this.color});
  factory _StatusList.fromJson(Map<String, dynamic> json) =>
      _$StatusListFromJson(json);

  @override
  @JsonKey(name: "status")
  final String? status;
  @override
  @JsonKey(name: "color")
  final String? color;

  /// Create a copy of StatusList
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StatusListCopyWith<_StatusList> get copyWith =>
      __$StatusListCopyWithImpl<_StatusList>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$StatusListToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StatusList &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.color, color) || other.color == color));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, color);

  @override
  String toString() {
    return 'StatusList(status: $status, color: $color)';
  }
}

/// @nodoc
abstract mixin class _$StatusListCopyWith<$Res>
    implements $StatusListCopyWith<$Res> {
  factory _$StatusListCopyWith(
          _StatusList value, $Res Function(_StatusList) _then) =
      __$StatusListCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "status") String? status,
      @JsonKey(name: "color") String? color});
}

/// @nodoc
class __$StatusListCopyWithImpl<$Res> implements _$StatusListCopyWith<$Res> {
  __$StatusListCopyWithImpl(this._self, this._then);

  final _StatusList _self;
  final $Res Function(_StatusList) _then;

  /// Create a copy of StatusList
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = freezed,
    Object? color = freezed,
  }) {
    return _then(_StatusList(
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
