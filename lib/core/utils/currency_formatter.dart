import 'package:intl/intl.dart';

String formatCurrency(double amount, {String symbol = '₹'}) {
  final formatter = NumberFormat.currency(
    symbol: symbol,
    decimalDigits: amount.truncateToDouble() == amount ? 0 : 2,
  );
  return formatter.format(amount);
}
