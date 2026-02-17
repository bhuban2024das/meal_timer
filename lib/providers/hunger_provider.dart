import 'package:flutter/material.dart';

class HungerProvider extends ChangeNotifier {
  int _level = 3;

  int get level => _level;

  void setLevel(int value) {
    _level = value;
    notifyListeners();
  }
}
