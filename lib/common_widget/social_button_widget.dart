// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:shaq_shariff/gen/colors.gen.dart';

// class SocialButtonWidget extends StatelessWidget {
//   const SocialButtonWidget({
//     super.key,
//     required this.onTap,
//     required this.icon,
//   });

//   final VoidCallback onTap;
//   final String icon;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: EdgeInsets.all(8.sp),
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           border: Border.all(color: AppColors.c999999),
//         ),
//         child: SvgPicture.asset(icon),
//       ),
//     );
//   }
// }
