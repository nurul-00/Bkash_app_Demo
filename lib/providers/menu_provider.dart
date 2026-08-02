import 'package:flutter/material.dart';

/// Tracks which item in the bKash Menu drawer is currently selected/highlighted.
class MenuProvider extends ChangeNotifier {
  int _selectedIndex = 0;
  bool _isEnglish = true;

  int get selectedIndex => _selectedIndex;
  bool get isEnglish => _isEnglish;

  void selectItem(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void setLanguage(bool english) {
    _isEnglish = english;
    notifyListeners();
  }
}
