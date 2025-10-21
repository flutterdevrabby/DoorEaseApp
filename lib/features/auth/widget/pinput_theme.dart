import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import '../../../gen/colors.gen.dart';

class PinputThemeWidget {
  static PinTheme defaultTheme(BuildContext context) {
    return PinTheme(
      width: 62.w,
      height: 59.h,
      textStyle: TextStyle(fontSize: 24, color: AppColors.c00121A),
      decoration: BoxDecoration(
        color: AppColors.cFFFFFF,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(color: AppColors.cDDDDDD, width: 2),
      ),
    );
  }

  static PinTheme focusedTheme(BuildContext context) {
    return defaultTheme(context).copyDecorationWith(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(15.r),
      border: Border.all(color: AppColors.c02537B, width: 2),
    );
  }

  static PinTheme submittedTheme(BuildContext context) {
    return defaultTheme(context).copyDecorationWith(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(15.r),
      border: Border.all(color: AppColors.c02537B, width: 2),
    );
  }

  static PinTheme errorTheme(BuildContext context) {
    return defaultTheme(context).copyDecorationWith(
      color: Colors.red[100],
      borderRadius: BorderRadius.circular(15.r),
      border: Border.all(color: Colors.red, width: 2),
    );
  }
}
