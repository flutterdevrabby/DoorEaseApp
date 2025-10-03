import 'package:flutter/material.dart';

class OwnerAreaProvider extends ChangeNotifier {
  List<Map<String, dynamic>> areaForms = [
    {
      "areaType": null, 
      "isCoupleVisible": false,
      "isFamilyVisible": false,
      "isPartyVisible": false,
    }
  ];

  void addNewAreaForm() {
    areaForms.add({
      "areaType": null,
      "isCoupleVisible": false,
      "isFamilyVisible": false,
      "isPartyVisible": false,
    });
    notifyListeners();
  }

  void toggleVisibility(int index, String type) {
    if (index >= 0 && index < areaForms.length) {
      String key = "is${type}Visible";
      areaForms[index][key] = !areaForms[index][key];
      notifyListeners();
    }
  }

  void updateAreaType(int index, String value) {
    if (index >= 0 && index < areaForms.length) {
      areaForms[index]["areaType"] = value;
      notifyListeners();
    }
  }

  // /// **Remove a form, ensuring at least one remains**
  // void removeAreaForm(int index) {
  //   if (areaForms.length > 1) {
  //     areaForms.removeAt(index);
  //     notifyListeners();
  //   }
  // }
}
