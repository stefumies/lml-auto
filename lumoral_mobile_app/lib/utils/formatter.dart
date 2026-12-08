import 'package:intl/intl.dart';

String formatShopifyAmount(String amount, String currency) {
  double parsed = double.parse(amount);
  final formattedAmount = NumberFormat.currency(symbol: "$currency ").format(parsed);
  return formattedAmount;
}

String formatTime(int? time) {
  return time == null ? '' : time.toString().padLeft(2, '0');
}

String formatName(String? fullName) {
  return (fullName ?? '').split(' ')[0];
}
