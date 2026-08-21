// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MemberBalanceImpl _$$MemberBalanceImplFromJson(Map<String, dynamic> json) =>
    _$MemberBalanceImpl(
      memberId: json['memberId'] as String,
      totalPaid: (json['totalPaid'] as num).toDouble(),
      totalOwed: (json['totalOwed'] as num).toDouble(),
      netBalance: (json['netBalance'] as num).toDouble(),
    );

Map<String, dynamic> _$$MemberBalanceImplToJson(_$MemberBalanceImpl instance) =>
    <String, dynamic>{
      'memberId': instance.memberId,
      'totalPaid': instance.totalPaid,
      'totalOwed': instance.totalOwed,
      'netBalance': instance.netBalance,
    };

_$SettlementTransferImpl _$$SettlementTransferImplFromJson(
        Map<String, dynamic> json) =>
    _$SettlementTransferImpl(
      fromMemberId: json['fromMemberId'] as String,
      toMemberId: json['toMemberId'] as String,
      amount: (json['amount'] as num).toDouble(),
    );

Map<String, dynamic> _$$SettlementTransferImplToJson(
        _$SettlementTransferImpl instance) =>
    <String, dynamic>{
      'fromMemberId': instance.fromMemberId,
      'toMemberId': instance.toMemberId,
      'amount': instance.amount,
    };

_$SettlementSummaryImpl _$$SettlementSummaryImplFromJson(
        Map<String, dynamic> json) =>
    _$SettlementSummaryImpl(
      workspaceId: json['workspaceId'] as String,
      periodStart: DateTime.parse(json['periodStart'] as String),
      periodEnd: DateTime.parse(json['periodEnd'] as String),
      balances: (json['balances'] as List<dynamic>)
          .map((e) => MemberBalance.fromJson(e as Map<String, dynamic>))
          .toList(),
      transfers: (json['transfers'] as List<dynamic>)
          .map((e) => SettlementTransfer.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$SettlementSummaryImplToJson(
        _$SettlementSummaryImpl instance) =>
    <String, dynamic>{
      'workspaceId': instance.workspaceId,
      'periodStart': instance.periodStart.toIso8601String(),
      'periodEnd': instance.periodEnd.toIso8601String(),
      'balances': instance.balances,
      'transfers': instance.transfers,
    };
