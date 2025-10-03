
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class MultiSelectDropdownScreen extends StatefulWidget {
//   @override
//   _MultiSelectDropdownScreenState createState() =>
//       _MultiSelectDropdownScreenState();
// }

// class _MultiSelectDropdownScreenState extends State<MultiSelectDropdownScreen> {
//   final List<String> items = [
//     'Select All',
//     'Kids-Friendly Zone',
//     'Pet Friendly',
//     'Wheelchair accessible',
//   ];

//   List<String> selectedItems = [];

//   void _toggleSelection(String item, Function menuSetState) {
//     setState(() {
//       if (item == 'Select All') {
//         if (selectedItems.contains('Select All')) {
//           // যদি "Select All" আগে থেকে সিলেক্ট থাকে, সব আনসিলেক্ট করবো
//           selectedItems.clear();
//         } else {
//           // সব আইটেম সিলেক্ট করবো
//           selectedItems = List.from(items);
//         }
//       } else {
//         // সাধারণ আইটেমের ক্ষেত্রে
//         if (selectedItems.contains(item)) {
//           selectedItems.remove(item);
//         } else {
//           selectedItems.add(item);
//         }

//         // চেক করবো, সব আইটেম সিলেক্ট থাকলে "Select All" যোগ করবো
//         if (selectedItems.length == items.length - 1) {
//           selectedItems.add('Select All');
//         } else {
//           selectedItems.remove('Select All');
//         }
//       }
//       menuSetState(() {}); // Dropdown UI আপডেট
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Container(
//         padding: EdgeInsets.all(8.sp),
//         width: double.infinity,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(8.r),
//           color: AppColors.cFFFFFF,
//           border: Border.all(color: AppColors.cE9E9E9),
//         ),
//         child: DropdownButtonHideUnderline(
//           child: DropdownButton2<String>(
//             isExpanded: true,
//             hint: Text(
//               'Select Items',
//               style: TextFontStyle.headline16w400CFFFFFFPoppins.copyWith(
//                 color: AppColors.c999999,
//               ),
//             ),
//             items: items.map((item) {
//               return DropdownMenuItem(
//                 value: item,
//                 enabled: false,
//                 child: StatefulBuilder(
//                   builder: (context, menuSetState) {
//                     final isSelected = selectedItems.contains(item);
//                     return InkWell(
//                       onTap: () {
//                         _toggleSelection(item, menuSetState);
//                       },
//                       child: Container(
//                         height: double.infinity,
//                         padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                         child: Row(
//                           children: [
//                             Icon(
//                               isSelected
//                                   ? Icons.check_box_outlined
//                                   : Icons.check_box_outline_blank,
//                               color: isSelected ? Colors.orange : Colors.grey,
//                             ),
//                             const SizedBox(width: 16),
//                             Expanded(
//                               child: Text(
//                                 item,
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               );
//             }).toList(),
//             value: selectedItems.isEmpty ? null : selectedItems.last,
//             onChanged: (value) {},
//             selectedItemBuilder: (context) {
//               return items.map(
//                 (item) {
//                   return Container(
//                     alignment: AlignmentDirectional.center,
//                     child: Text(
//                       selectedItems.isEmpty
//                           ? "Select Items"
//                           : selectedItems.join(', '),
//                       style: TextFontStyle.headline16w500c222222Poppins,
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   );
//                 },
//               ).toList();
//             },
//             buttonStyleData: const ButtonStyleData(
//               padding: EdgeInsets.only(left: 16, right: 8),
//               height: 40,
//               width: 200,
//             ),
//             menuItemStyleData: const MenuItemStyleData(
//               height: 40,
//               padding: EdgeInsets.zero,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
