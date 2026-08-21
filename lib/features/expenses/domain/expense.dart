import 'package:freezed_annotation/freezed_annotation.dart';

part 'expense.freezed.dart';
part 'expense.g.dart';

enum SplitType { equal, customAmount, percentage }

@freezed
class Expense with _$Expense {
  const Expense._();

  const factory Expense({
    required String id,
    required String workspaceId,
    required double amount,
    required String category,
    required DateTime date,
    required String paidByMemberId,
    String? description,
    String? receiptUrl,
    String? receiptLocalPath,
    String? receiptBase64,
    @Default([]) List<String> sharedWithMemberIds,
    @Default(SplitType.equal) SplitType splitType,
    @Default({}) Map<String, double> customSplits,
    @Default(false) bool pendingSync,
    required DateTime createdAt,
  }) = _Expense;

  factory Expense.fromJson(Map<String, dynamic> json) =>
      _$ExpenseFromJson(json);

  bool get isShared => sharedWithMemberIds.isNotEmpty;

  Map<String, double> get perMemberShare {
    if (sharedWithMemberIds.isEmpty) {
      return {paidByMemberId: amount};
    }

    switch (splitType) {
      case SplitType.equal:
        final count = sharedWithMemberIds.length;
        final perPerson = amount / count;
        return {for (final m in sharedWithMemberIds) m: perPerson};

      case SplitType.customAmount:
        return customSplits;

      case SplitType.percentage:
        return customSplits.map(
          (m, pct) => MapEntry(m, (amount * pct) / 100.0),
        );
    }
  }
}
