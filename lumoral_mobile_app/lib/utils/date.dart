import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';

DateTime? _convertToDateTime(dynamic value) {
  if (value is DateTime) {
    return value;
  } else if (value is String) {
    try {
      return DateTime.parse(value).toLocal();
    } catch (e) {
      return null;
    }
  }

  return null;
}

String? toYearMonthDay(String date) {
  return DateFormat.yMd().format(DateTime.parse(date)).toString();
}

bool isSameDate(dynamic date, {required dynamic asDate}) {
  DateTime? convertedDate = _convertToDateTime(date);
  DateTime? convertedAsDate = _convertToDateTime(asDate);

  return convertedDate?.day == convertedAsDate?.day &&
      convertedDate?.month == convertedAsDate?.month &&
      convertedDate?.year == convertedAsDate?.year;
}

String getLocalizedMonth(BuildContext context, DateTime day) {
  String currentMonth = DateFormat.MMMM().format(day);
  final localize = getAppLocalizations(context);

  switch (currentMonth) {
    case "January":
      return localize.january;
    case "February":
      return localize.february;
    case "March":
      return localize.march;
    case "April":
      return localize.april;
    case "May":
      return localize.may;
    case "June":
      return localize.june;
    case "July":
      return localize.july;
    case "August":
      return localize.august;
    case "September":
      return localize.september;
    case "October":
      return localize.october;
    case "November":
      return localize.november;
    case "December":
      return localize.december;
    default:
      return DateFormat.yMMMM().format(day);
  }
}
