import 'package:flutter_test/flutter_test.dart';
import 'package:copilot_week5/utils/formatters.dart';

void main() {
  test('formatDate formats correctly', () {
    final date = DateTime(2020, 1, 2);
    expect(formatDate(date), '02/01/2020');
  });

  test('formatDateTime formats correctly', () {
    final date = DateTime(2020, 1, 2, 15, 5);
    expect(formatDateTime(date), '02/01/2020 15:05');
  });

  test('formatCurrency formats with symbol', () {
    expect(formatCurrency(12.5, locale: 'en_US', symbol: r'$'), r'$12.50');
  });
}
