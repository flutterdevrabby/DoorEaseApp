import 'package:flutter/material.dart';

class OwnerTimePickProvider extends ChangeNotifier {
  bool isChecked = false;

  void toggleCheckBox() {
    isChecked = !isChecked;
    notifyListeners();
  }

  bool isCheckedLunch = false;
  void toggleLunchCheckBox() {
    isCheckedLunch = !isCheckedLunch;
    notifyListeners();
  }

  bool isCheckedDinner = false;
  void toggleDinnerCheckBox() {
    isCheckedDinner = !isCheckedDinner;
    notifyListeners();
  }
}
