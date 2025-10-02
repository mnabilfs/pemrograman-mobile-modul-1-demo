import 'package:flutter/material.dart';

class TimeProvider with ChangeNotifier {
  DateTime _now = DateTime.now();

  DateTime get now => _now;

  void refreshTime() {
    _now = DateTime.now();
    notifyListeners();
  }
}
