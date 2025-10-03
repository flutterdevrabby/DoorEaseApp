import 'package:flutter/material.dart';

class OfferProvider extends ChangeNotifier {
  int? _selectedvalue;
  String _selectedfilled = '';
  String get selectedfilled => _selectedfilled;
  int? get selectedValue => _selectedvalue;
  void toggleSelectedRadio(int vlaue) {
    _selectedvalue = vlaue;
    notifyListeners();
  }

  void updateValue(String value) {
    _selectedfilled = value;
    notifyListeners();
  }
}
