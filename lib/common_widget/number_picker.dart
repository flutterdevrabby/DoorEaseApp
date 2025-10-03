// import 'package:country_code_picker/country_code_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:shaq_shariff/constants/text_font_style.dart';
// import 'package:shaq_shariff/gen/colors.gen.dart';

// class PhoneTextField extends StatelessWidget {
//   const PhoneTextField(
//       {super.key, required this.controller, this.prefixIconOnChanged});

//   final TextEditingController controller;
//   final void Function(CountryCode)? prefixIconOnChanged;

//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       style: TextFontStyle.headline14w500C222222Poppins,
//       controller: controller,
//       keyboardType: TextInputType.phone,
//       inputFormatters: [
//         FilteringTextInputFormatter.digitsOnly,
//       ],
//       validator: (value) {
//         if (value == null || value.isEmpty) {
//           return 'Phone number field is required';
//         }
//         return null;
//       },
//       decoration: InputDecoration(
//         // fillColor: AppColors.primaryColor,
//         filled: true,
//         fillColor: AppColors.cFFFFFF,
//         hintText: "Enter Number",
//         hintStyle: TextFontStyle.headline14w400C999999Poppins.copyWith(
//           fontSize: 14.sp,
//         ),
//         border: OutlineInputBorder(
//             borderSide: BorderSide.none,
//             borderRadius: BorderRadius.circular(8.r)),
//         prefixIcon: CountryCodePicker(
//             onChanged: prefixIconOnChanged,
//             initialSelection: 'US',
//             showCountryOnly: false,
//             showOnlyCountryWhenClosed: false,
//             showFlag: true,
//             showFlagDialog: true,
//             alignLeft: false,
//             padding: EdgeInsets.all(8.sp),
//             textStyle: TextFontStyle.headline12w400C999999Poppins),
//       ),
//     );
//   }
// }
