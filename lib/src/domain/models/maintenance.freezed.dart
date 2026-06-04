// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'maintenance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Maintenance _$MaintenanceFromJson(Map<String, dynamic> json) {
  return _Maintenance.fromJson(json);
}

/// @nodoc
mixin _$Maintenance {
  String get id => throw _privateConstructorUsedError;
  String get vehicleId => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get categoryId => throw _privateConstructorUsedError;

  /// Serializes this Maintenance to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Maintenance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MaintenanceCopyWith<Maintenance> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaintenanceCopyWith<$Res> {
  factory $MaintenanceCopyWith(
    Maintenance value,
    $Res Function(Maintenance) then,
  ) = _$MaintenanceCopyWithImpl<$Res, Maintenance>;
  @useResult
  $Res call({
    String id,
    String vehicleId,
    DateTime date,
    String description,
    double amount,
    String categoryId,
  });
}

/// @nodoc
class _$MaintenanceCopyWithImpl<$Res, $Val extends Maintenance>
    implements $MaintenanceCopyWith<$Res> {
  _$MaintenanceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Maintenance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleId = null,
    Object? date = null,
    Object? description = null,
    Object? amount = null,
    Object? categoryId = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            vehicleId: null == vehicleId
                ? _value.vehicleId
                : vehicleId // ignore: cast_nullable_to_non_nullable
                      as String,
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            categoryId: null == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MaintenanceImplCopyWith<$Res>
    implements $MaintenanceCopyWith<$Res> {
  factory _$$MaintenanceImplCopyWith(
    _$MaintenanceImpl value,
    $Res Function(_$MaintenanceImpl) then,
  ) = __$$MaintenanceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String vehicleId,
    DateTime date,
    String description,
    double amount,
    String categoryId,
  });
}

/// @nodoc
class __$$MaintenanceImplCopyWithImpl<$Res>
    extends _$MaintenanceCopyWithImpl<$Res, _$MaintenanceImpl>
    implements _$$MaintenanceImplCopyWith<$Res> {
  __$$MaintenanceImplCopyWithImpl(
    _$MaintenanceImpl _value,
    $Res Function(_$MaintenanceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Maintenance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleId = null,
    Object? date = null,
    Object? description = null,
    Object? amount = null,
    Object? categoryId = null,
  }) {
    return _then(
      _$MaintenanceImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        vehicleId: null == vehicleId
            ? _value.vehicleId
            : vehicleId // ignore: cast_nullable_to_non_nullable
                  as String,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        categoryId: null == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MaintenanceImpl implements _Maintenance {
  const _$MaintenanceImpl({
    required this.id,
    required this.vehicleId,
    required this.date,
    required this.description,
    required this.amount,
    required this.categoryId,
  });

  factory _$MaintenanceImpl.fromJson(Map<String, dynamic> json) =>
      _$$MaintenanceImplFromJson(json);

  @override
  final String id;
  @override
  final String vehicleId;
  @override
  final DateTime date;
  @override
  final String description;
  @override
  final double amount;
  @override
  final String categoryId;

  @override
  String toString() {
    return 'Maintenance(id: $id, vehicleId: $vehicleId, date: $date, description: $description, amount: $amount, categoryId: $categoryId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaintenanceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    vehicleId,
    date,
    description,
    amount,
    categoryId,
  );

  /// Create a copy of Maintenance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MaintenanceImplCopyWith<_$MaintenanceImpl> get copyWith =>
      __$$MaintenanceImplCopyWithImpl<_$MaintenanceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MaintenanceImplToJson(this);
  }
}

abstract class _Maintenance implements Maintenance {
  const factory _Maintenance({
    required final String id,
    required final String vehicleId,
    required final DateTime date,
    required final String description,
    required final double amount,
    required final String categoryId,
  }) = _$MaintenanceImpl;

  factory _Maintenance.fromJson(Map<String, dynamic> json) =
      _$MaintenanceImpl.fromJson;

  @override
  String get id;
  @override
  String get vehicleId;
  @override
  DateTime get date;
  @override
  String get description;
  @override
  double get amount;
  @override
  String get categoryId;

  /// Create a copy of Maintenance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MaintenanceImplCopyWith<_$MaintenanceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MaintenanceCategory _$MaintenanceCategoryFromJson(Map<String, dynamic> json) {
  return _MaintenanceCategory.fromJson(json);
}

/// @nodoc
mixin _$MaintenanceCategory {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this MaintenanceCategory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MaintenanceCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MaintenanceCategoryCopyWith<MaintenanceCategory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaintenanceCategoryCopyWith<$Res> {
  factory $MaintenanceCategoryCopyWith(
    MaintenanceCategory value,
    $Res Function(MaintenanceCategory) then,
  ) = _$MaintenanceCategoryCopyWithImpl<$Res, MaintenanceCategory>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class _$MaintenanceCategoryCopyWithImpl<$Res, $Val extends MaintenanceCategory>
    implements $MaintenanceCategoryCopyWith<$Res> {
  _$MaintenanceCategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MaintenanceCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MaintenanceCategoryImplCopyWith<$Res>
    implements $MaintenanceCategoryCopyWith<$Res> {
  factory _$$MaintenanceCategoryImplCopyWith(
    _$MaintenanceCategoryImpl value,
    $Res Function(_$MaintenanceCategoryImpl) then,
  ) = __$$MaintenanceCategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$MaintenanceCategoryImplCopyWithImpl<$Res>
    extends _$MaintenanceCategoryCopyWithImpl<$Res, _$MaintenanceCategoryImpl>
    implements _$$MaintenanceCategoryImplCopyWith<$Res> {
  __$$MaintenanceCategoryImplCopyWithImpl(
    _$MaintenanceCategoryImpl _value,
    $Res Function(_$MaintenanceCategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MaintenanceCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$MaintenanceCategoryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MaintenanceCategoryImpl implements _MaintenanceCategory {
  const _$MaintenanceCategoryImpl({required this.id, required this.name});

  factory _$MaintenanceCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$MaintenanceCategoryImplFromJson(json);

  @override
  final String id;
  @override
  final String name;

  @override
  String toString() {
    return 'MaintenanceCategory(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaintenanceCategoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of MaintenanceCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MaintenanceCategoryImplCopyWith<_$MaintenanceCategoryImpl> get copyWith =>
      __$$MaintenanceCategoryImplCopyWithImpl<_$MaintenanceCategoryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MaintenanceCategoryImplToJson(this);
  }
}

abstract class _MaintenanceCategory implements MaintenanceCategory {
  const factory _MaintenanceCategory({
    required final String id,
    required final String name,
  }) = _$MaintenanceCategoryImpl;

  factory _MaintenanceCategory.fromJson(Map<String, dynamic> json) =
      _$MaintenanceCategoryImpl.fromJson;

  @override
  String get id;
  @override
  String get name;

  /// Create a copy of MaintenanceCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MaintenanceCategoryImplCopyWith<_$MaintenanceCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
