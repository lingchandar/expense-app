// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settlement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MemberBalance _$MemberBalanceFromJson(Map<String, dynamic> json) {
  return _MemberBalance.fromJson(json);
}

/// @nodoc
mixin _$MemberBalance {
  String get memberId => throw _privateConstructorUsedError;
  double get totalPaid => throw _privateConstructorUsedError;
  double get totalOwed => throw _privateConstructorUsedError;
  double get netBalance => throw _privateConstructorUsedError;

  /// Serializes this MemberBalance to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MemberBalance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MemberBalanceCopyWith<MemberBalance> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MemberBalanceCopyWith<$Res> {
  factory $MemberBalanceCopyWith(
          MemberBalance value, $Res Function(MemberBalance) then) =
      _$MemberBalanceCopyWithImpl<$Res, MemberBalance>;
  @useResult
  $Res call(
      {String memberId, double totalPaid, double totalOwed, double netBalance});
}

/// @nodoc
class _$MemberBalanceCopyWithImpl<$Res, $Val extends MemberBalance>
    implements $MemberBalanceCopyWith<$Res> {
  _$MemberBalanceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MemberBalance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? memberId = null,
    Object? totalPaid = null,
    Object? totalOwed = null,
    Object? netBalance = null,
  }) {
    return _then(_value.copyWith(
      memberId: null == memberId
          ? _value.memberId
          : memberId // ignore: cast_nullable_to_non_nullable
              as String,
      totalPaid: null == totalPaid
          ? _value.totalPaid
          : totalPaid // ignore: cast_nullable_to_non_nullable
              as double,
      totalOwed: null == totalOwed
          ? _value.totalOwed
          : totalOwed // ignore: cast_nullable_to_non_nullable
              as double,
      netBalance: null == netBalance
          ? _value.netBalance
          : netBalance // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MemberBalanceImplCopyWith<$Res>
    implements $MemberBalanceCopyWith<$Res> {
  factory _$$MemberBalanceImplCopyWith(
          _$MemberBalanceImpl value, $Res Function(_$MemberBalanceImpl) then) =
      __$$MemberBalanceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String memberId, double totalPaid, double totalOwed, double netBalance});
}

/// @nodoc
class __$$MemberBalanceImplCopyWithImpl<$Res>
    extends _$MemberBalanceCopyWithImpl<$Res, _$MemberBalanceImpl>
    implements _$$MemberBalanceImplCopyWith<$Res> {
  __$$MemberBalanceImplCopyWithImpl(
      _$MemberBalanceImpl _value, $Res Function(_$MemberBalanceImpl) _then)
      : super(_value, _then);

  /// Create a copy of MemberBalance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? memberId = null,
    Object? totalPaid = null,
    Object? totalOwed = null,
    Object? netBalance = null,
  }) {
    return _then(_$MemberBalanceImpl(
      memberId: null == memberId
          ? _value.memberId
          : memberId // ignore: cast_nullable_to_non_nullable
              as String,
      totalPaid: null == totalPaid
          ? _value.totalPaid
          : totalPaid // ignore: cast_nullable_to_non_nullable
              as double,
      totalOwed: null == totalOwed
          ? _value.totalOwed
          : totalOwed // ignore: cast_nullable_to_non_nullable
              as double,
      netBalance: null == netBalance
          ? _value.netBalance
          : netBalance // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MemberBalanceImpl implements _MemberBalance {
  const _$MemberBalanceImpl(
      {required this.memberId,
      required this.totalPaid,
      required this.totalOwed,
      required this.netBalance});

  factory _$MemberBalanceImpl.fromJson(Map<String, dynamic> json) =>
      _$$MemberBalanceImplFromJson(json);

  @override
  final String memberId;
  @override
  final double totalPaid;
  @override
  final double totalOwed;
  @override
  final double netBalance;

  @override
  String toString() {
    return 'MemberBalance(memberId: $memberId, totalPaid: $totalPaid, totalOwed: $totalOwed, netBalance: $netBalance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MemberBalanceImpl &&
            (identical(other.memberId, memberId) ||
                other.memberId == memberId) &&
            (identical(other.totalPaid, totalPaid) ||
                other.totalPaid == totalPaid) &&
            (identical(other.totalOwed, totalOwed) ||
                other.totalOwed == totalOwed) &&
            (identical(other.netBalance, netBalance) ||
                other.netBalance == netBalance));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, memberId, totalPaid, totalOwed, netBalance);

  /// Create a copy of MemberBalance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MemberBalanceImplCopyWith<_$MemberBalanceImpl> get copyWith =>
      __$$MemberBalanceImplCopyWithImpl<_$MemberBalanceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MemberBalanceImplToJson(
      this,
    );
  }
}

abstract class _MemberBalance implements MemberBalance {
  const factory _MemberBalance(
      {required final String memberId,
      required final double totalPaid,
      required final double totalOwed,
      required final double netBalance}) = _$MemberBalanceImpl;

  factory _MemberBalance.fromJson(Map<String, dynamic> json) =
      _$MemberBalanceImpl.fromJson;

  @override
  String get memberId;
  @override
  double get totalPaid;
  @override
  double get totalOwed;
  @override
  double get netBalance;

  /// Create a copy of MemberBalance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MemberBalanceImplCopyWith<_$MemberBalanceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SettlementTransfer _$SettlementTransferFromJson(Map<String, dynamic> json) {
  return _SettlementTransfer.fromJson(json);
}

/// @nodoc
mixin _$SettlementTransfer {
  String get fromMemberId => throw _privateConstructorUsedError;
  String get toMemberId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;

  /// Serializes this SettlementTransfer to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SettlementTransfer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SettlementTransferCopyWith<SettlementTransfer> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SettlementTransferCopyWith<$Res> {
  factory $SettlementTransferCopyWith(
          SettlementTransfer value, $Res Function(SettlementTransfer) then) =
      _$SettlementTransferCopyWithImpl<$Res, SettlementTransfer>;
  @useResult
  $Res call({String fromMemberId, String toMemberId, double amount});
}

/// @nodoc
class _$SettlementTransferCopyWithImpl<$Res, $Val extends SettlementTransfer>
    implements $SettlementTransferCopyWith<$Res> {
  _$SettlementTransferCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SettlementTransfer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromMemberId = null,
    Object? toMemberId = null,
    Object? amount = null,
  }) {
    return _then(_value.copyWith(
      fromMemberId: null == fromMemberId
          ? _value.fromMemberId
          : fromMemberId // ignore: cast_nullable_to_non_nullable
              as String,
      toMemberId: null == toMemberId
          ? _value.toMemberId
          : toMemberId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SettlementTransferImplCopyWith<$Res>
    implements $SettlementTransferCopyWith<$Res> {
  factory _$$SettlementTransferImplCopyWith(_$SettlementTransferImpl value,
          $Res Function(_$SettlementTransferImpl) then) =
      __$$SettlementTransferImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String fromMemberId, String toMemberId, double amount});
}

/// @nodoc
class __$$SettlementTransferImplCopyWithImpl<$Res>
    extends _$SettlementTransferCopyWithImpl<$Res, _$SettlementTransferImpl>
    implements _$$SettlementTransferImplCopyWith<$Res> {
  __$$SettlementTransferImplCopyWithImpl(_$SettlementTransferImpl _value,
      $Res Function(_$SettlementTransferImpl) _then)
      : super(_value, _then);

  /// Create a copy of SettlementTransfer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromMemberId = null,
    Object? toMemberId = null,
    Object? amount = null,
  }) {
    return _then(_$SettlementTransferImpl(
      fromMemberId: null == fromMemberId
          ? _value.fromMemberId
          : fromMemberId // ignore: cast_nullable_to_non_nullable
              as String,
      toMemberId: null == toMemberId
          ? _value.toMemberId
          : toMemberId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SettlementTransferImpl implements _SettlementTransfer {
  const _$SettlementTransferImpl(
      {required this.fromMemberId,
      required this.toMemberId,
      required this.amount});

  factory _$SettlementTransferImpl.fromJson(Map<String, dynamic> json) =>
      _$$SettlementTransferImplFromJson(json);

  @override
  final String fromMemberId;
  @override
  final String toMemberId;
  @override
  final double amount;

  @override
  String toString() {
    return 'SettlementTransfer(fromMemberId: $fromMemberId, toMemberId: $toMemberId, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SettlementTransferImpl &&
            (identical(other.fromMemberId, fromMemberId) ||
                other.fromMemberId == fromMemberId) &&
            (identical(other.toMemberId, toMemberId) ||
                other.toMemberId == toMemberId) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, fromMemberId, toMemberId, amount);

  /// Create a copy of SettlementTransfer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SettlementTransferImplCopyWith<_$SettlementTransferImpl> get copyWith =>
      __$$SettlementTransferImplCopyWithImpl<_$SettlementTransferImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SettlementTransferImplToJson(
      this,
    );
  }
}

abstract class _SettlementTransfer implements SettlementTransfer {
  const factory _SettlementTransfer(
      {required final String fromMemberId,
      required final String toMemberId,
      required final double amount}) = _$SettlementTransferImpl;

  factory _SettlementTransfer.fromJson(Map<String, dynamic> json) =
      _$SettlementTransferImpl.fromJson;

  @override
  String get fromMemberId;
  @override
  String get toMemberId;
  @override
  double get amount;

  /// Create a copy of SettlementTransfer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SettlementTransferImplCopyWith<_$SettlementTransferImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SettlementSummary _$SettlementSummaryFromJson(Map<String, dynamic> json) {
  return _SettlementSummary.fromJson(json);
}

/// @nodoc
mixin _$SettlementSummary {
  String get workspaceId => throw _privateConstructorUsedError;
  DateTime get periodStart => throw _privateConstructorUsedError;
  DateTime get periodEnd => throw _privateConstructorUsedError;
  List<MemberBalance> get balances => throw _privateConstructorUsedError;
  List<SettlementTransfer> get transfers => throw _privateConstructorUsedError;

  /// Serializes this SettlementSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SettlementSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SettlementSummaryCopyWith<SettlementSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SettlementSummaryCopyWith<$Res> {
  factory $SettlementSummaryCopyWith(
          SettlementSummary value, $Res Function(SettlementSummary) then) =
      _$SettlementSummaryCopyWithImpl<$Res, SettlementSummary>;
  @useResult
  $Res call(
      {String workspaceId,
      DateTime periodStart,
      DateTime periodEnd,
      List<MemberBalance> balances,
      List<SettlementTransfer> transfers});
}

/// @nodoc
class _$SettlementSummaryCopyWithImpl<$Res, $Val extends SettlementSummary>
    implements $SettlementSummaryCopyWith<$Res> {
  _$SettlementSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SettlementSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workspaceId = null,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? balances = null,
    Object? transfers = null,
  }) {
    return _then(_value.copyWith(
      workspaceId: null == workspaceId
          ? _value.workspaceId
          : workspaceId // ignore: cast_nullable_to_non_nullable
              as String,
      periodStart: null == periodStart
          ? _value.periodStart
          : periodStart // ignore: cast_nullable_to_non_nullable
              as DateTime,
      periodEnd: null == periodEnd
          ? _value.periodEnd
          : periodEnd // ignore: cast_nullable_to_non_nullable
              as DateTime,
      balances: null == balances
          ? _value.balances
          : balances // ignore: cast_nullable_to_non_nullable
              as List<MemberBalance>,
      transfers: null == transfers
          ? _value.transfers
          : transfers // ignore: cast_nullable_to_non_nullable
              as List<SettlementTransfer>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SettlementSummaryImplCopyWith<$Res>
    implements $SettlementSummaryCopyWith<$Res> {
  factory _$$SettlementSummaryImplCopyWith(_$SettlementSummaryImpl value,
          $Res Function(_$SettlementSummaryImpl) then) =
      __$$SettlementSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String workspaceId,
      DateTime periodStart,
      DateTime periodEnd,
      List<MemberBalance> balances,
      List<SettlementTransfer> transfers});
}

/// @nodoc
class __$$SettlementSummaryImplCopyWithImpl<$Res>
    extends _$SettlementSummaryCopyWithImpl<$Res, _$SettlementSummaryImpl>
    implements _$$SettlementSummaryImplCopyWith<$Res> {
  __$$SettlementSummaryImplCopyWithImpl(_$SettlementSummaryImpl _value,
      $Res Function(_$SettlementSummaryImpl) _then)
      : super(_value, _then);

  /// Create a copy of SettlementSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workspaceId = null,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? balances = null,
    Object? transfers = null,
  }) {
    return _then(_$SettlementSummaryImpl(
      workspaceId: null == workspaceId
          ? _value.workspaceId
          : workspaceId // ignore: cast_nullable_to_non_nullable
              as String,
      periodStart: null == periodStart
          ? _value.periodStart
          : periodStart // ignore: cast_nullable_to_non_nullable
              as DateTime,
      periodEnd: null == periodEnd
          ? _value.periodEnd
          : periodEnd // ignore: cast_nullable_to_non_nullable
              as DateTime,
      balances: null == balances
          ? _value._balances
          : balances // ignore: cast_nullable_to_non_nullable
              as List<MemberBalance>,
      transfers: null == transfers
          ? _value._transfers
          : transfers // ignore: cast_nullable_to_non_nullable
              as List<SettlementTransfer>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SettlementSummaryImpl implements _SettlementSummary {
  const _$SettlementSummaryImpl(
      {required this.workspaceId,
      required this.periodStart,
      required this.periodEnd,
      required final List<MemberBalance> balances,
      required final List<SettlementTransfer> transfers})
      : _balances = balances,
        _transfers = transfers;

  factory _$SettlementSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SettlementSummaryImplFromJson(json);

  @override
  final String workspaceId;
  @override
  final DateTime periodStart;
  @override
  final DateTime periodEnd;
  final List<MemberBalance> _balances;
  @override
  List<MemberBalance> get balances {
    if (_balances is EqualUnmodifiableListView) return _balances;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_balances);
  }

  final List<SettlementTransfer> _transfers;
  @override
  List<SettlementTransfer> get transfers {
    if (_transfers is EqualUnmodifiableListView) return _transfers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_transfers);
  }

  @override
  String toString() {
    return 'SettlementSummary(workspaceId: $workspaceId, periodStart: $periodStart, periodEnd: $periodEnd, balances: $balances, transfers: $transfers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SettlementSummaryImpl &&
            (identical(other.workspaceId, workspaceId) ||
                other.workspaceId == workspaceId) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.periodEnd, periodEnd) ||
                other.periodEnd == periodEnd) &&
            const DeepCollectionEquality().equals(other._balances, _balances) &&
            const DeepCollectionEquality()
                .equals(other._transfers, _transfers));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      workspaceId,
      periodStart,
      periodEnd,
      const DeepCollectionEquality().hash(_balances),
      const DeepCollectionEquality().hash(_transfers));

  /// Create a copy of SettlementSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SettlementSummaryImplCopyWith<_$SettlementSummaryImpl> get copyWith =>
      __$$SettlementSummaryImplCopyWithImpl<_$SettlementSummaryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SettlementSummaryImplToJson(
      this,
    );
  }
}

abstract class _SettlementSummary implements SettlementSummary {
  const factory _SettlementSummary(
          {required final String workspaceId,
          required final DateTime periodStart,
          required final DateTime periodEnd,
          required final List<MemberBalance> balances,
          required final List<SettlementTransfer> transfers}) =
      _$SettlementSummaryImpl;

  factory _SettlementSummary.fromJson(Map<String, dynamic> json) =
      _$SettlementSummaryImpl.fromJson;

  @override
  String get workspaceId;
  @override
  DateTime get periodStart;
  @override
  DateTime get periodEnd;
  @override
  List<MemberBalance> get balances;
  @override
  List<SettlementTransfer> get transfers;

  /// Create a copy of SettlementSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SettlementSummaryImplCopyWith<_$SettlementSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
