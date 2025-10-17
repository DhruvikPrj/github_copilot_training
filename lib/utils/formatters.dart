import 'package:intl/intl.dart';

/// Formats a [DateTime] as dd/MM/yyyy.
String formatDate(DateTime date) {
  final formatter = DateFormat('dd/MM/yyyy');
  return formatter.format(date);
}

/// Formats a [DateTime] as dd/MM/yyyy HH:mm.
String formatDateTime(DateTime date) {
  final formatter = DateFormat('dd/MM/yyyy HH:mm');
  return formatter.format(date);
}

/// Formats [value] to a locale-aware currency string. Defaults to en_US.
String formatCurrency(
  double value, {
  String locale = 'en_US',
  String symbol = r'$',
}) {
  final format = NumberFormat.currency(locale: locale, symbol: symbol);
  return format.format(value);
}
