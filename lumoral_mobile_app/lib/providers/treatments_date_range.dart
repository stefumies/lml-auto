import 'package:flutter/material.dart';

class TreatmentsDateRange with ChangeNotifier {
  late String _from;
  late String _to;

  TreatmentsDateRange() {
    final now = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    _from = now.copyWith(month: now.month - 2).toUtc().toIso8601String();
    _to = now.copyWith(month: now.month + 2).toUtc().toIso8601String();
  }

  String get from => _from;

  String get to => _to;

  void setDateRange(DateTime from, DateTime to) {
    _from = from.toUtc().toIso8601String();
    _to = to.toUtc().toIso8601String();
    notifyListeners();
  }

  void reset() {
    final now = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    _from = now.copyWith(month: now.month - 2).toUtc().toIso8601String();
    _to = now.copyWith(month: now.month + 2).toUtc().toIso8601String();
    notifyListeners();
  }
}
