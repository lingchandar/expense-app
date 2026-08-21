// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Expense _$ExpenseFromJson(Map<String, dynamic> json) {
  return _Expense.fromJson(json);
}

/// @nodoc
mixin _$Expense {
  String get id => throw _privateConstructorUsedError;
  String get workspaceId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String get paidByMemberId => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get receiptUrl => throw _privateConstructorUsedError;
  String? get receiptLocalPath => throw _privateConstructorUsedError;
  String? get receiptBase64 => throw _privateConstructorUsedError;
  List<String> get sharedWithMemberIds => throw _privateConstructorUsedError;
  SplitType get splitType => throw _privateConstructorUsedError;
  Map<String, double> get customSplits => throw _privateConstructorUsedError;
  bool get pendingSync => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this Expense to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Expense
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExpenseCopyWith<Expense> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExpenseCopyWith<$Res> {
  factory $ExpenseCopyWith(Expense value, $Res Function(Expense) then) =
      _$ExpenseCopyWithImpl<$Res, Expense>;
  @useResult
  $Res call(
      {String id,
      String workspaceId,
      double amount,
      String category,
      DateTime date,
      String paidByMemberId,
      String? description,
      String? receiptUrl,
      String? receiptLocalPath,
      String? receiptBase64,
      List<String> sharedWithMemberIds,
      SplitType splitType,
      Map<String, double> customSplits,
      bool pendingSync,
      DateTime createdAt});
}

/// @nodoc
class _$ExpenseCopyWithImpl<$Res, $Val extends Expense>
    implements $ExpenseCopyWith<$Res> {
  _$ExpenseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Expense
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? workspaceId = null,
    Object? amount = null,
    Object? category = null,
    Object? date = null,
    Object? paidByMemberId = null,
    Object? description = freezed,
    Object? receiptUrl = freezed,
    Object? receiptLocalPath = freezed,
    Object? receiptBase64 = freezed,
    Object? sharedWithMemberIds = null,
    Object? splitType = null,
    Object? customSplits = null,
    Object? pendingSync = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      workspaceId: null == workspaceId
          ? _value.workspaceId
          : workspaceId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      paidByMemberId: null == paidByMemberId
          ? _value.paidByMemberId
          : paidByMemberId // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      receiptUrl: freezed == receiptUrl
          ? _value.receiptUrl
          : receiptUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      receiptLocalPath: freezed == receiptLocalPath
          ? _value.receiptLocalPath
          : receiptLocalPath // ignore: cast_nullable_to_non_nullable
              as String?,
      receiptBase64: freezed == receiptBase64
          ? _value.receiptBase64
          : receiptBase64 // ignore: cast_nullable_to_non_nullable
              as String?,
      sharedWithMemberIds: null == sharedWithMemberIds
          ? _value.sharedWithMemberIds
          : sharedWithMemberIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      splitType: null == splitType
          ? _value.splitType
          : splitType // ignore: cast_nullable_to_non_nullable
              as SplitType,
      customSplits: null == customSplits
          ? _value.customSplits
          : customSplits // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      pendingSync: null == pendingSync
          ? _value.pendingSync
          : pendingSync // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExpenseImplCopyWith<$Res> implements $ExpenseCopyWith<$Res> {
  factory _$$ExpenseImplCopyWith(
          _$ExpenseImpl value, $Res Function(_$ExpenseImpl) then) =
      __$$ExpenseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String workspaceId,
      double amount,
      String category,
      DateTime date,
      String paidByMemberId,
      String? description,
      String? receiptUrl,
      String? receiptLocalPath,
      String? receiptBase64,
      List<String> sharedWithMemberIds,
      SplitType splitType,
      Map<String, double> customSplits,
      bool pendingSync,
      DateTime createdAt});
}

/// @nodoc
class __$$ExpenseImplCopyWithImpl<$Res>
    extends _$ExpenseCopyWithImpl<$Res, _$ExpenseImpl>
    implements _$$ExpenseImplCopyWith<$Res> {
  __$$ExpenseImplCopyWithImpl(
      _$ExpenseImpl _value, $Res Function(_$ExpenseImpl) _then)
      : super(_value, _then);

  /// Create a copy of Expense
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? workspaceId = null,
    Object? amount = null,
    Object? category = null,
    Object? date = null,
    Object? paidByMemberId = null,
    Object? description = freezed,
    Object? receiptUrl = freezed,
    Object? receiptLocalPath = freezed,
    Object? receiptBase64 = freezed,
    Object? sharedWithMemberIds = null,
    Object? splitType = null,
    Object? customSplits = null,
    Object? pendingSync = null,
    Object? createdAt = null,
  }) {
    return _then(_$ExpenseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      workspaceId: null == workspaceId
          ? _value.workspaceId
          : workspaceId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      paidByMemberId: null == paidByMemberId
          ? _value.paidByMemberId
          : paidByMemberId // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      receiptUrl: freezed == receiptUrl
          ? _value.receiptUrl
          : receiptUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      receiptLocalPath: freezed == receiptLocalPath
          ? _value.receiptLocalPath
          : receiptLocalPath // ignore: cast_nullable_to_non_nullable
              as String?,
      receiptBase64: freezed == receiptBase64
          ? _value.receiptBase64
          : receiptBase64 // ignore: cast_nullable_to_non_nullable
              as String?,
      sharedWithMemberIds: null == sharedWithMemberIds
          ? _value._sharedWithMemberIds
          : sharedWithMemberIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      splitType: null == splitType
          ? _value.splitType
          : splitType // ignore: cast_nullable_to_non_nullable
              as SplitType,
      customSplits: null == customSplits
          ? _value._customSplits
          : customSplits // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      pendingSync: null == pendingSync
          ? _value.pendingSync
          : pendingSync // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ExpenseImpl extends _Expense {
  const _$ExpenseImpl(
      {required this.id,
      required this.workspaceId,
      required this.amount,
      required this.category,
      required this.date,
      required this.paidByMemberId,
      this.description,
      this.receiptUrl,
      this.receiptLocalPath,
      this.receiptBase64,
      final List<String> sharedWithMemberIds = const [],
      this.splitType = SplitType.equal,
      final Map<String, double> customSplits = const {},
      this.pendingSync = false,
      required this.createdAt})
      : _sharedWithMemberIds = sharedWithMemberIds,
        _customSplits = customSplits,
        super._();

  factory _$ExpenseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExpenseImplFromJson(json);

  @override
  final String id;
  @override
  final String workspaceId;
  @override
  final double amount;
  @override
  final String category;
  @override
  final DateTime date;
  @override
  final String paidByMemberId;
  @override
  final String? description;
  @override
  final String? receiptUrl;
  @override
  final String? receiptLocalPath;
  @override
  final String? receiptBase64;
  final List<String> _sharedWithMemberIds;
  @override
  @JsonKey()
  List<String> get sharedWithMemberIds {
    if (_sharedWithMemberIds is EqualUnmodifiableListView)
      return _sharedWithMemberIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sharedWithMemberIds);
  }

  @override
  @JsonKey()
  final SplitType splitType;
  final Map<String, double> _customSplits;
  @override
  @JsonKey()
  Map<String, double> get customSplits {
    if (_customSplits is EqualUnmodifiableMapView) return _customSplits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_customSplits);
  }

  @override
  @JsonKey()
  final bool pendingSync;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'Expense(id: $id, workspaceId: $workspaceId, amount: $amount, category: $category, date: $date, paidByMemberId: $paidByMemberId, description: $description, receiptUrl: $receiptUrl, receiptLocalPath: $receiptLocalPath, receiptBase64: $receiptBase64, sharedWithMemberIds: $sharedWithMemberIds, splitType: $splitType, customSplits: $customSplits, pendingSync: $pendingSync, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExpenseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.workspaceId, workspaceId) ||
                other.workspaceId == workspaceId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.paidByMemberId, paidByMemberId) ||
                other.paidByMemberId == paidByMemberId) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.receiptUrl, receiptUrl) ||
                other.receiptUrl == receiptUrl) &&
            (identical(other.receiptLocalPath, receiptLocalPath) ||
                other.receiptLocalPath == receiptLocalPath) &&
            (identical(other.receiptBase64, receiptBase64) ||
                other.receiptBase64 == receiptBase64) &&
            const DeepCollectionEquality()
                .equals(other._sharedWithMemberIds, _sharedWithMemberIds) &&
            (identical(other.splitType, splitType) ||
                other.splitType == splitType) &&
            const DeepCollectionEquality()
                .equals(other._customSplits, _customSplits) &&
            (identical(other.pendingSync, pendingSync) ||
                other.pendingSync == pendingSync) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      workspaceId,
      amount,
      category,
      date,
      paidByMemberId,
      description,
      receiptUrl,
      receiptLocalPath,
      receiptBase64,
      const DeepCollectionEquality().hash(_sharedWithMemberIds),
      splitType,
      const DeepCollectionEquality().hash(_customSplits),
      pendingSync,
      createdAt);

  /// Create a copy of Expense
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExpenseImplCopyWith<_$ExpenseImpl> get copyWith =>
      __$$ExpenseImplCopyWithImpl<_$ExpenseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExpenseImplToJson(
      this,
    );
  }
}

abstract class _Expense extends Expense {
  const factory _Expense(
      {required final String id,
      required final String workspaceId,
      required final double amount,
      required final String category,
      required final DateTime date,
      required final String paidByMemberId,
      final String? description,
      final String? receiptUrl,
      final String? receiptLocalPath,
      final String? receiptBase64,
      final List<String> sharedWithMemberIds,
      final SplitType splitType,
      final Map<String, double> customSplits,
      final bool pendingSync,
      required final DateTime createdAt}) = _$ExpenseImpl;
  const _Expense._() : super._();

  factory _Expense.fromJson(Map<String, dynamic> json) = _$ExpenseImpl.fromJson;

  @override
  String get id;
  @override
  String get workspaceId;
  @override
  double get amount;
  @override
  String get category;
  @override
  DateTime get date;
  @override
  String get paidByMemberId;
  @override
  String? get description;
  @override
  String? get receiptUrl;
  @override
  String? get receiptLocalPath;
  @override
  String? get receiptBase64;
  @override
  List<String> get sharedWithMemberIds;
  @override
  SplitType get splitType;
  @override
  Map<String, double> get customSplits;
  @override
  bool get pendingSync;
  @override
  DateTime get createdAt;

  /// Create a copy of Expense
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExpenseImplCopyWith<_$ExpenseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
