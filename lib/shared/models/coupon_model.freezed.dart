// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coupon_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CouponModel _$CouponModelFromJson(Map<String, dynamic> json) {
  return _CouponModel.fromJson(json);
}

/// @nodoc
mixin _$CouponModel {
  String get id => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  double? get minimumPurchase => throw _privateConstructorUsedError;
  double? get maximumDiscount => throw _privateConstructorUsedError;
  int get usageCount => throw _privateConstructorUsedError;
  int get usageLimit => throw _privateConstructorUsedError;
  int get perUserLimit => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  List<String> get applicableCategories => throw _privateConstructorUsedError;
  List<String> get excludedProducts => throw _privateConstructorUsedError;
  DateTime get startDate => throw _privateConstructorUsedError;
  DateTime get endDate => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this CouponModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CouponModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CouponModelCopyWith<CouponModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CouponModelCopyWith<$Res> {
  factory $CouponModelCopyWith(
    CouponModel value,
    $Res Function(CouponModel) then,
  ) = _$CouponModelCopyWithImpl<$Res, CouponModel>;
  @useResult
  $Res call({
    String id,
    String code,
    String description,
    String type,
    double value,
    double? minimumPurchase,
    double? maximumDiscount,
    int usageCount,
    int usageLimit,
    int perUserLimit,
    bool isActive,
    List<String> applicableCategories,
    List<String> excludedProducts,
    DateTime startDate,
    DateTime endDate,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$CouponModelCopyWithImpl<$Res, $Val extends CouponModel>
    implements $CouponModelCopyWith<$Res> {
  _$CouponModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CouponModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? description = null,
    Object? type = null,
    Object? value = null,
    Object? minimumPurchase = freezed,
    Object? maximumDiscount = freezed,
    Object? usageCount = null,
    Object? usageLimit = null,
    Object? perUserLimit = null,
    Object? isActive = null,
    Object? applicableCategories = null,
    Object? excludedProducts = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double,
            minimumPurchase: freezed == minimumPurchase
                ? _value.minimumPurchase
                : minimumPurchase // ignore: cast_nullable_to_non_nullable
                      as double?,
            maximumDiscount: freezed == maximumDiscount
                ? _value.maximumDiscount
                : maximumDiscount // ignore: cast_nullable_to_non_nullable
                      as double?,
            usageCount: null == usageCount
                ? _value.usageCount
                : usageCount // ignore: cast_nullable_to_non_nullable
                      as int,
            usageLimit: null == usageLimit
                ? _value.usageLimit
                : usageLimit // ignore: cast_nullable_to_non_nullable
                      as int,
            perUserLimit: null == perUserLimit
                ? _value.perUserLimit
                : perUserLimit // ignore: cast_nullable_to_non_nullable
                      as int,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            applicableCategories: null == applicableCategories
                ? _value.applicableCategories
                : applicableCategories // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            excludedProducts: null == excludedProducts
                ? _value.excludedProducts
                : excludedProducts // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            startDate: null == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            endDate: null == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CouponModelImplCopyWith<$Res>
    implements $CouponModelCopyWith<$Res> {
  factory _$$CouponModelImplCopyWith(
    _$CouponModelImpl value,
    $Res Function(_$CouponModelImpl) then,
  ) = __$$CouponModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String code,
    String description,
    String type,
    double value,
    double? minimumPurchase,
    double? maximumDiscount,
    int usageCount,
    int usageLimit,
    int perUserLimit,
    bool isActive,
    List<String> applicableCategories,
    List<String> excludedProducts,
    DateTime startDate,
    DateTime endDate,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$CouponModelImplCopyWithImpl<$Res>
    extends _$CouponModelCopyWithImpl<$Res, _$CouponModelImpl>
    implements _$$CouponModelImplCopyWith<$Res> {
  __$$CouponModelImplCopyWithImpl(
    _$CouponModelImpl _value,
    $Res Function(_$CouponModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CouponModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? description = null,
    Object? type = null,
    Object? value = null,
    Object? minimumPurchase = freezed,
    Object? maximumDiscount = freezed,
    Object? usageCount = null,
    Object? usageLimit = null,
    Object? perUserLimit = null,
    Object? isActive = null,
    Object? applicableCategories = null,
    Object? excludedProducts = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$CouponModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double,
        minimumPurchase: freezed == minimumPurchase
            ? _value.minimumPurchase
            : minimumPurchase // ignore: cast_nullable_to_non_nullable
                  as double?,
        maximumDiscount: freezed == maximumDiscount
            ? _value.maximumDiscount
            : maximumDiscount // ignore: cast_nullable_to_non_nullable
                  as double?,
        usageCount: null == usageCount
            ? _value.usageCount
            : usageCount // ignore: cast_nullable_to_non_nullable
                  as int,
        usageLimit: null == usageLimit
            ? _value.usageLimit
            : usageLimit // ignore: cast_nullable_to_non_nullable
                  as int,
        perUserLimit: null == perUserLimit
            ? _value.perUserLimit
            : perUserLimit // ignore: cast_nullable_to_non_nullable
                  as int,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        applicableCategories: null == applicableCategories
            ? _value._applicableCategories
            : applicableCategories // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        excludedProducts: null == excludedProducts
            ? _value._excludedProducts
            : excludedProducts // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        startDate: null == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        endDate: null == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CouponModelImpl implements _CouponModel {
  const _$CouponModelImpl({
    required this.id,
    required this.code,
    required this.description,
    this.type = 'percentage',
    required this.value,
    this.minimumPurchase,
    this.maximumDiscount,
    this.usageCount = 0,
    this.usageLimit = 0,
    this.perUserLimit = 0,
    this.isActive = true,
    final List<String> applicableCategories = const [],
    final List<String> excludedProducts = const [],
    required this.startDate,
    required this.endDate,
    this.createdAt,
    this.updatedAt,
  }) : _applicableCategories = applicableCategories,
       _excludedProducts = excludedProducts;

  factory _$CouponModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CouponModelImplFromJson(json);

  @override
  final String id;
  @override
  final String code;
  @override
  final String description;
  @override
  @JsonKey()
  final String type;
  @override
  final double value;
  @override
  final double? minimumPurchase;
  @override
  final double? maximumDiscount;
  @override
  @JsonKey()
  final int usageCount;
  @override
  @JsonKey()
  final int usageLimit;
  @override
  @JsonKey()
  final int perUserLimit;
  @override
  @JsonKey()
  final bool isActive;
  final List<String> _applicableCategories;
  @override
  @JsonKey()
  List<String> get applicableCategories {
    if (_applicableCategories is EqualUnmodifiableListView)
      return _applicableCategories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_applicableCategories);
  }

  final List<String> _excludedProducts;
  @override
  @JsonKey()
  List<String> get excludedProducts {
    if (_excludedProducts is EqualUnmodifiableListView)
      return _excludedProducts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_excludedProducts);
  }

  @override
  final DateTime startDate;
  @override
  final DateTime endDate;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'CouponModel(id: $id, code: $code, description: $description, type: $type, value: $value, minimumPurchase: $minimumPurchase, maximumDiscount: $maximumDiscount, usageCount: $usageCount, usageLimit: $usageLimit, perUserLimit: $perUserLimit, isActive: $isActive, applicableCategories: $applicableCategories, excludedProducts: $excludedProducts, startDate: $startDate, endDate: $endDate, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CouponModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.minimumPurchase, minimumPurchase) ||
                other.minimumPurchase == minimumPurchase) &&
            (identical(other.maximumDiscount, maximumDiscount) ||
                other.maximumDiscount == maximumDiscount) &&
            (identical(other.usageCount, usageCount) ||
                other.usageCount == usageCount) &&
            (identical(other.usageLimit, usageLimit) ||
                other.usageLimit == usageLimit) &&
            (identical(other.perUserLimit, perUserLimit) ||
                other.perUserLimit == perUserLimit) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            const DeepCollectionEquality().equals(
              other._applicableCategories,
              _applicableCategories,
            ) &&
            const DeepCollectionEquality().equals(
              other._excludedProducts,
              _excludedProducts,
            ) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    code,
    description,
    type,
    value,
    minimumPurchase,
    maximumDiscount,
    usageCount,
    usageLimit,
    perUserLimit,
    isActive,
    const DeepCollectionEquality().hash(_applicableCategories),
    const DeepCollectionEquality().hash(_excludedProducts),
    startDate,
    endDate,
    createdAt,
    updatedAt,
  );

  /// Create a copy of CouponModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CouponModelImplCopyWith<_$CouponModelImpl> get copyWith =>
      __$$CouponModelImplCopyWithImpl<_$CouponModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CouponModelImplToJson(this);
  }
}

abstract class _CouponModel implements CouponModel {
  const factory _CouponModel({
    required final String id,
    required final String code,
    required final String description,
    final String type,
    required final double value,
    final double? minimumPurchase,
    final double? maximumDiscount,
    final int usageCount,
    final int usageLimit,
    final int perUserLimit,
    final bool isActive,
    final List<String> applicableCategories,
    final List<String> excludedProducts,
    required final DateTime startDate,
    required final DateTime endDate,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$CouponModelImpl;

  factory _CouponModel.fromJson(Map<String, dynamic> json) =
      _$CouponModelImpl.fromJson;

  @override
  String get id;
  @override
  String get code;
  @override
  String get description;
  @override
  String get type;
  @override
  double get value;
  @override
  double? get minimumPurchase;
  @override
  double? get maximumDiscount;
  @override
  int get usageCount;
  @override
  int get usageLimit;
  @override
  int get perUserLimit;
  @override
  bool get isActive;
  @override
  List<String> get applicableCategories;
  @override
  List<String> get excludedProducts;
  @override
  DateTime get startDate;
  @override
  DateTime get endDate;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of CouponModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CouponModelImplCopyWith<_$CouponModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
