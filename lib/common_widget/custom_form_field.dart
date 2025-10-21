// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/text_font_style.dart';
import '../gen/colors.gen.dart';

final class CustomFormField extends StatelessWidget {
  final String? hintText;
  final double? hintFontSize;
  final String? labelText;
  final TextEditingController? controller;
  final TextInputType? inputType;
  final double? fieldHeight;
  final int? maxline;
  final String? Function(String?)? validator;
  final bool? validation;
  final Widget? suffixIcon;
  final String? prefixIcon;
  final bool isObsecure;
  final bool isPass;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final Function(String)? onFieldSubmitted;
  final Function(String)? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final TextStyle? labelStyle;
  final TextStyle? style;
  final bool? isEnabled;
  final double? cursorHeight;
  final Color? disableColor;
  final bool isRead;
  final bool? noBorder;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final Color? fillColor;

  const CustomFormField({
    super.key,
    this.hintText,
    this.labelText,
    this.controller,
    this.inputType,
    this.fieldHeight,
    this.maxline,
    this.validator,
    this.validation = false,
    this.suffixIcon,
    this.prefixIcon,
    this.isObsecure = false,
    this.isPass = false,
    this.focusNode,
    this.textInputAction = TextInputAction.next,
    this.onFieldSubmitted,
    this.onChanged,
    this.inputFormatters,
    this.labelStyle,
    this.isEnabled,
    this.style,
    this.cursorHeight,
    this.disableColor,
    this.isRead = false,
    this.borderRadius,
    this.padding,
    this.hintFontSize,
    this.fillColor,
    this.noBorder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? EdgeInsets.zero,
      child: TextFormField(
        readOnly: isRead,
        cursorHeight: cursorHeight ?? 20.h,
        cursorColor: AppColors.c222222,
        focusNode: focusNode,
        obscureText: isPass ? isObsecure : false,
        textInputAction: textInputAction,
        autovalidateMode: validation!
            ? AutovalidateMode.always
            : AutovalidateMode.onUserInteraction,
        validator: validator,
        maxLines: maxline ?? 1,
        controller: controller,
        onFieldSubmitted: onFieldSubmitted,
        onChanged: onChanged,
        inputFormatters: inputFormatters,
        enabled: isEnabled,
        decoration: InputDecoration(
          filled: true,
          fillColor: fillColor ?? AppColors.cFFFFFF,
          isDense: true,
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon != null
              ? Padding(
                  padding: EdgeInsets.all(12.sp),
                  child: SvgPicture.asset(
                    prefixIcon!,
                    width: 20.w,
                    height: 20.h,
                    fit: BoxFit.contain,
                    colorFilter: ColorFilter.mode(
                      Color.fromARGB(255, 134, 130, 130),
                      BlendMode.srcIn,
                    ),
                  ),
                )
              : null,
          hintText: hintText,
          hintStyle:
              labelStyle ??
              TextFontStyle.headline14w400c414042Poppins.copyWith(
                color: AppColors.cA5A5A5,
                fontSize: hintFontSize ?? 14.sp,
              ),
          labelText: labelText,
          errorStyle: TextStyle(
            fontSize: 10.sp,
            fontWeight: FontWeight.w400,
            // color: AppColors.cD12E34,
          ),
          focusedErrorBorder: _borderStyle(AppColors.cD90000),
          focusedBorder: _borderStyle(AppColors.c02537B, width: 1.5.w),
          disabledBorder: _borderStyle(
            disableColor ?? AppColors.cDDDDDD.withOpacity(0.19),
          ),
          errorBorder: _borderStyle(Colors.red),
          enabledBorder: _borderStyle(AppColors.cDDDDDD, width: 1.3.w),
          // focusedErrorBorder: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
          //   borderSide: BorderSide(
          //     color: AppColors.cFF7A01,
          //     width: 1.w,
          //   ),
          // ),
          // focusedBorder: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
          //   borderSide: BorderSide(
          //     color: AppColors.cFF7A01,
          //     width: 1.w,
          //   ),
          // ),
          // disabledBorder: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
          //   borderSide: const BorderSide(
          //     // color: disableColor ?? AppColors.c6D6D6D.withOpacity(0.19),
          //     width: 1,
          //   ),
          // ),
          // errorBorder: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
          //   borderSide: const BorderSide(
          //     color: Colors.red,
          //     width: 1,
          //   ),
          // ),
          // enabledBorder: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
          //   borderSide: BorderSide(
          //     color: AppColors.cBABABA,
          //     width: 0.5.w,
          //   ),
          // ),
        ),
        style:
            style ??
            TextFontStyle.headline14w500c61BBFFPoppins.copyWith(
              color: AppColors.c02537B,
            ),
        keyboardType: inputType,
      ),
    );
  }

  OutlineInputBorder _borderStyle(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
      borderSide: noBorder == true
          ? BorderSide.none
          : BorderSide(color: color, width: width),
    );
  }
}
