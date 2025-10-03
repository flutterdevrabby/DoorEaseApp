// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';


// class CustomUploadImagePickiedItemWidget extends StatelessWidget {
//   final VoidCallback uploadPickedImage;
//   final bool borderColor;
//   const CustomUploadImagePickiedItemWidget({
//     super.key,
//     required this.imagepicker,
//     required this.uploadPickedImage, required this.borderColor, 
//   });

//   final ValueNotifier<XFile?> imagepicker;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(16.sp),
//       decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12.r),
//           border: Border.all(
//             color: borderColor?AppColors.cE9E9E9:Colors.transparent,
//           ),
//           color: AppColors.cFFFFFF),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           RichText(
//             textAlign: TextAlign.center,
//             text: TextSpan(
//               text: "Upload Item Photo",
//               style: TextFontStyle.headline16w400CFFFFFFPoppins,
//               children: [
//                 TextSpan(
//                   text: "*",
//                   style: TextFontStyle.headline16w400CFFFFFFPoppins
//                       .copyWith(color: AppColors.cFF2323),
//                 )
//               ],
//             ),
//           ),
//           UIHelper.verticalSpace(8.h),
//           Center(
//             child: GestureDetector(
//               onTap: uploadPickedImage,
//               child: ValueListenableBuilder(
//                 valueListenable: imagepicker,
//                 builder: (context, value, child) {
//                   return Container(
//                     height: 80.h,
//                     width: 80.w,
//                     decoration: BoxDecoration(
//                         color: AppColors.cFFEEE6,
//                         shape: BoxShape.circle,
//                         border: value == null
//                             ? Border.all(color: AppColors.cFF9501)
//                             : null),
//                     child: value == null
//                         ? Padding(
//                             padding: EdgeInsets.all(24.sp),
//                             child: SvgPicture.asset(
//                               Assets.icons.upload,
//                               width: 24.w,
//                             ),
//                           )
//                         : ClipOval(
//                             child: Image.file(
//                               File(value.path),
//                               fit: BoxFit.cover,
//                               height: 80.w,
//                               width: 80.w,
//                             ),
//                           ),
//                   );
//                 },
//               ),
//             ),
//           ),
//           UIHelper.verticalSpace(8.h),
//           Center(
//             child: Text(
//               "Upload File (PDF, JPG, PNG, DOC)",
//               style: TextFontStyle.headline12w400C999999Poppins,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
