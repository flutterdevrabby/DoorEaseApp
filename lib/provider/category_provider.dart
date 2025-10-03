import 'package:flutter/material.dart';

class CategoryProvider with ChangeNotifier {
  List<Map<String, dynamic>> categories = [
    {
      "categoryName": "",
      "itemName": "",
      "price": "",
      "image": null,
    },
  ];

  void addNewCategory() {
    categories.add({
      "categoryName": "",
      "itemName": "",
      "price": "",
      "image": null,
    });
    notifyListeners();
  }

  void updateCategoryData(int index, String key, dynamic value) {
    categories[index][key] = value;
    notifyListeners();
  }

  List<Map<String, dynamic>> item = [
    {
      "item": '',
      "price": '',
      "image": '',
    }
  ];
  void addItem() {
    item.add({
      "item": "",
      "price": "",
      "image": "",
    });
    notifyListeners();
  }

  void updateItemData(int index, String key, dynamic value) {
    item[index][key] = value;
    notifyListeners();
  }
}
