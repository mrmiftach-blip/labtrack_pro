import 'package:intl/intl.dart';

class Formatters {
  static final NumberFormat _numberFormat = NumberFormat('#,##0.00');
  static final DateFormat _dateFormat = DateFormat('dd MMM yyyy, HH:mm');

  static String number(double v) => _numberFormat.format(v);
  static String dateTime(DateTime d) => _dateFormat.format(d);
}