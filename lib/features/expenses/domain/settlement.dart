import 'package:freezed_annotation/freezed_annotation.dart';

part 'settlement.freezed.dart';
part 'settlement.g.dart';

@freezed
class MemberBalance with _$MemberBalance {
  const factory MemberBalance({
    required String memberId,
    required double totalPaid,
    required double totalOwed,
    required double netBalance,
  }) = _MemberBalance;

  factory MemberBalance.fromJson(Map<String, dynamic> json) =>
      _$MemberBalanceFromJson(json);
}

@freezed
class SettlementTransfer with _$SettlementTransfer {
  const factory SettlementTransfer({
    required String fromMemberId,
    required String toMemberId,
    required double amount,
  }) = _SettlementTransfer;

  factory SettlementTransfer.fromJson(Map<String, dynamic> json) =>
      _$SettlementTransferFromJson(json);
}

@freezed
class SettlementSummary with _$SettlementSummary {
  const factory SettlementSummary({
    required String workspaceId,
    required DateTime periodStart,
    required DateTime periodEnd,
    required List<MemberBalance> balances,
    required List<SettlementTransfer> transfers,
  }) = _SettlementSummary;

  factory SettlementSummary.fromJson(Map<String, dynamic> json) =>
      _$SettlementSummaryFromJson(json);
}
