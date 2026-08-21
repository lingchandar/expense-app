// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ExpenseImpl _$$ExpenseImplFromJson(Map<String, dynamic> json) =>
    _$ExpenseImpl(
      id: json['id'] as String,
      workspaceId: json['workspaceId'] as String,
      amount: (json['amount'] as num).toDouble(),
      category: json['category'] as String,
      date: DateTime.parse(json['date'] as String),
      paidByMemberId: json['paidByMemberId'] as String,
      description: json['description'] as String?,
      receiptUrl: json['receiptUrl'] as String?,
      receiptLocalPath: json['receiptLocalPath'] as String?,
      receiptBase64: json['receiptBase64'] as String?,
      sharedWithMemberIds: (json['sharedWithMemberIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      splitType: $enumDecodeNullable(_$SplitTypeEnumMap, json['splitType']) ??
          SplitType.equal,
      customSplits: (json['customSplits'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toDouble()),
          ) ??
          const {},
      pendingSync: json['pendingSync'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$ExpenseImplToJson(_$ExpenseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workspaceId': instance.workspaceId,
      'amount': instance.amount,
      'category': instance.category,
      'date': instance.date.toIso8601String(),
      'paidByMemberId': instance.paidByMemberId,
      'description': instance.description,
      'receiptUrl': instance.receiptUrl,
      'receiptLocalPath': instance.receiptLocalPath,
      'receiptBase64': instance.receiptBase64,
      'sharedWithMemberIds': instance.sharedWithMemberIds,
      'splitType': _$SplitTypeEnumMap[instance.splitType]!,
      'customSplits': instance.customSplits,
      'pendingSync': instance.pendingSync,
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$SplitTypeEnumMap = {
  SplitType.equal: 'equal',
  SplitType.customAmount: 'customAmount',
  SplitType.percentage: 'percentage',
};
