
import 'package:intl/intl.dart';

class Formatters {
  static String formatDate(DateTime date) =>
      DateFormat('dd/MM/yyyy').format(date);

  static String formatCurrency(double amount) =>
      "${amount.toStringAsFixed(3)} TND";
}
