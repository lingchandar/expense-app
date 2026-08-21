import 'dart:io';
import 'package:csv/csv.dart';
import 'package:excel/excel.dart' as xls;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../../core/utils/currency_formatter.dart';
import '../../expenses/domain/expense.dart';
import '../../onboarding/domain/workspace.dart';

class ReportExportService {
  const ReportExportService();

  String _memberName(List<WorkspaceMember> members, String id) => members
      .firstWhere((m) => m.id == id,
          orElse: () => WorkspaceMember(id: id, name: 'Unknown', role: MemberRole.member))
      .name;

  Future<File> exportCsv({
    required List<Expense> expenses,
    required List<WorkspaceMember> members,
    required String fileName,
  }) async {
    final rows = <List<dynamic>>[
      ['Date', 'Category', 'Amount', 'Paid By', 'Description', 'Shared With'],
      ...expenses.map((e) => [
            e.date.toIso8601String(),
            e.category,
            e.amount,
            _memberName(members, e.paidByMemberId),
            e.description ?? '',
            e.sharedWithMemberIds.map((id) => _memberName(members, id)).join('; '),
          ]),
    ];
    final csvString = const ListToCsvConverter().convert(rows);
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$fileName.csv');
    return file.writeAsString(csvString);
  }

  Future<File> exportExcel({
    required List<Expense> expenses,
    required List<WorkspaceMember> members,
    required String fileName,
  }) async {
    final workbook = xls.Excel.createExcel();
    final sheet = workbook['Expenses'];
    sheet.appendRow([
      xls.TextCellValue('Date'),
      xls.TextCellValue('Category'),
      xls.TextCellValue('Amount'),
      xls.TextCellValue('Paid By'),
      xls.TextCellValue('Description'),
      xls.TextCellValue('Shared With'),
    ]);
    for (final e in expenses) {
      sheet.appendRow([
        xls.TextCellValue(e.date.toIso8601String()),
        xls.TextCellValue(e.category),
        xls.DoubleCellValue(e.amount),
        xls.TextCellValue(_memberName(members, e.paidByMemberId)),
        xls.TextCellValue(e.description ?? ''),
        xls.TextCellValue(
            e.sharedWithMemberIds.map((id) => _memberName(members, id)).join('; ')),
      ]);
    }
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$fileName.xlsx');
    final bytes = workbook.encode();
    await file.writeAsBytes(bytes!);
    return file;
  }

  Future<File> exportPdf({
    required List<Expense> expenses,
    required List<WorkspaceMember> members,
    required String fileName,
    required String title,
  }) async {
    final doc = pw.Document();
    final total = expenses.fold<double>(0, (sum, e) => sum + e.amount);

    doc.addPage(
      pw.MultiPage(
        build: (context) => [
          pw.Header(level: 0, text: title),
          pw.Paragraph(text: 'Total: ${formatCurrency(total)}'),
          pw.TableHelper.fromTextArray(
            headers: ['Date', 'Category', 'Amount', 'Paid By', 'Description'],
            data: expenses
                .map((e) => [
                      e.date.toString().split(' ').first,
                      e.category,
                      formatCurrency(e.amount),
                      _memberName(members, e.paidByMemberId),
                      e.description ?? '',
                    ])
                .toList(),
            cellAlignment: pw.Alignment.centerLeft,
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
          ),
        ],
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$fileName.pdf');
    await file.writeAsBytes(await doc.save());
    return file;
  }
}
