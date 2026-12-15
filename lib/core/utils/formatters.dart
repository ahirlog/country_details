import 'package:intl/intl.dart';

/// Locale-aware number formatting used across the UI.
abstract final class Formatters {
  static String compact(num value) => NumberFormat.compact().format(value);

  static String decimal(num value, {int maxFractionDigits = 0}) =>
      (NumberFormat.decimalPattern()..maximumFractionDigits = maxFractionDigits)
          .format(value);

  static String coordinates(double lat, double lng) {
    String part(double v, String pos, String neg) =>
        '${v.abs().toStringAsFixed(2)}° ${v >= 0 ? pos : neg}';
    return '${part(lat, 'N', 'S')}, ${part(lng, 'E', 'W')}';
  }

  static String date(DateTime value) =>
      DateFormat.yMMMd().add_jm().format(value.toLocal());

  static String capitalize(String value) => value.isEmpty
      ? value
      : '${value[0].toUpperCase()}${value.substring(1).toLowerCase()}';
}
