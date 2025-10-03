import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/text_font_style.dart';
import '../gen/colors.gen.dart';


class CustomButton extends StatelessWidget {
  final VoidCallback onTap;
  final String btnName;
  final double? width;
  final double? height;
  final bool? status;
  final bool? textStaus;
  final bool? borderBg;
  final double? fontSize;
  final EdgeInsetsGeometry? margin;
  final double? borderRadius;

  const CustomButton(
      {super.key,
      required this.onTap,
      required this.btnName,
      this.width,
      this.height,
      this.margin,
      this.status = true,
      this.borderBg = true,
      this.fontSize,
      this.textStaus = true, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: margin ?? EdgeInsets.zero,
        width: width ?? double.maxFinite,
        height: height ?? 59.h,
        clipBehavior: Clip.antiAlias,
        decoration: status == true
            ? ShapeDecoration(
                color: AppColors.c02537B,
                shape: RoundedRectangleBorder(
                  borderRadius:  BorderRadius.circular(borderRadius ?? 70.r),
                ),
              )
            : BoxDecoration(
                borderRadius:  BorderRadius.circular(borderRadius ?? 70.r),
                color: AppColors.cCCDDE5,
                border: Border.all(
                    color: borderBg == false
                        ? AppColors.cB8CFDB
                        : AppColors.c02537B,
                    width: borderBg == false ? 0.5 : 1)),
        child: Center(
          child: Text(
            btnName,
            style: TextFontStyle.headline18w600CFFFFFFPoppins.copyWith(
              color: textStaus == true ? AppColors.c02537B : AppColors.cFFFFFF,
            ),
          ),
        ),
      ),
    );
    // return GestureDetector(
    //   onTap: onTap,
    //   child: Container(
    //     alignment: Alignment.center,
    //     height: height ?? 50.h,
    //     width: width ?? double.maxFinite,
    //     decoration: BoxDecoration(
    //       color: AppColors.c003925,
    //       borderRadius: BorderRadius.circular(12.r),
    //     ),
    // child:
    //   ),
    // );
  }
}
