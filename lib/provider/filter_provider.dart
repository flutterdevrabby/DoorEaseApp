import 'package:flutter/material.dart';

class FilterProvider extends ChangeNotifier {
  final List<FilterItem> _filterItems = [
    FilterItem(
        category: "Average Price", subcategories: ["-20%", "-30%", "-40%"]),
    FilterItem(
        category: "Special Discount",
        subcategories: ["Subcategory A", "Subcategory B"]),
    FilterItem(
        category: "Seating", subcategories: ["Inside", "Outside", "Rooftop"]),
    FilterItem(
        category: "Cuisine",
        subcategories: ["European", "Indian", "Italian", "British"]),
    FilterItem(
        category: "Facilities",
        subcategories: ["Wifi", "Air conditioning", "Pet friendly"]),
  ];

  List<FilterItem> get filterItems => _filterItems;

  // Toggle checkbox selection
  void toggleSubcategory(String category, String subcategory) {
    int categoryIndex =
        _filterItems.indexWhere((item) => item.category == category);

    if (categoryIndex != -1) {
      if (_filterItems[categoryIndex]
          .selectedSubcategories
          .contains(subcategory)) {
        _filterItems[categoryIndex].selectedSubcategories.remove(subcategory);
      } else {
        _filterItems[categoryIndex].selectedSubcategories.add(subcategory);
      }
      notifyListeners();
    }
  }

  // Get selected filters
  List<Map<String, dynamic>> getSelectedFilters() {
    return _filterItems
        .where((item) => item.selectedSubcategories.isNotEmpty)
        .map((item) => {
              "category": item.category,
              "selectedSubcategories": item.selectedSubcategories,
            })
        .toList();
  }
}

class FilterItem {
  String category;
  List<String> subcategories;
  List<String> selectedSubcategories; // ✅ Should be mutable

  FilterItem({
    required this.category,
    required this.subcategories,
    List<String>? selectedSubcategories, // Change here
  }) : selectedSubcategories = selectedSubcategories ?? []; // ✅ Mutable list
}
