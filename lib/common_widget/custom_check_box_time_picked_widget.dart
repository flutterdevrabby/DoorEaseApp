
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:shaq_shariff/constants/text_font_style.dart';
// import 'package:shaq_shariff/gen/colors.gen.dart';

// class CustomCheckBoxWidget extends StatelessWidget {
//   final String titile;
//   final bool value;
//   final ValueChanged<bool?> onChanged;
//   const CustomCheckBoxWidget({
//     super.key,
//     required this.titile,
//     required this.value,
//     required this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           titile,
//           style: TextFontStyle.headline16w400CFFFFFFPoppins
//               .copyWith(color: AppColors.c222222),
//         ),
//         SizedBox(
//           height: 24.h,
//           width: 24.w,
//           child: Checkbox(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(5),
//               ),
//               value: value,
//               onChanged: onChanged),
//         ),
//       ],
//     );
//   }
// }
