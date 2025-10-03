// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';


// class CustomAddMoreButton extends StatelessWidget {
//   final String titile;
//   final VoidCallback onTap;
//   const CustomAddMoreButton({
//     super.key, required this.titile, required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap:  onTap,
//       child: Container(
//         margin: EdgeInsets.symmetric(horizontal: 30.w),
//         padding: EdgeInsets.all(16.sp),
//         decoration: BoxDecoration(
//           border: Border.all(color: AppColors.cFF7A01),
//           borderRadius: BorderRadius.circular(12.r),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             SvgPicture.asset(
//               Assets.icons.addIcon,
//               width: 24.w,
//             ),
//             Text(
//               titile,
//               style: TextFontStyle.headline18w500CFFFFFFPoppins
//                   .copyWith(color: AppColors.cFF7A01),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
