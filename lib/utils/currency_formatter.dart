import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final NumberFormat _nairaFormat = NumberFormat.currency(
    symbol: '₦',
    decimalDigits: 0,
  );

  static final NumberFormat _nairaWithDecimals = NumberFormat.currency(
    symbol: '₦',
    decimalDigits: 2,
  );

  static String format(double amount, {bool showDecimals = false}) {
    if (showDecimals) {
      return _nairaWithDecimals.format(amount);
    }
    return _nairaFormat.format(amount);
  }
}
