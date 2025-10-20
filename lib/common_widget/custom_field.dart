import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/text_font_style.dart';
import '../gen/colors.gen.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final String? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final bool readOnly;
  final bool enabled;
  final int? maxLength;
  final int maxLines;
  final FocusNode? focusNode;
  final EdgeInsetsGeometry? contentPadding;
  final Function(String)? onChanged;
  final Function(String)? onFieldSubmitted;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final VoidCallback? onTap;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final Color? fillColor;
  final bool filled;
  final String obscuringCharacter;
  final ColorFilter? prefixIconColorFilter;

  // Border Customization
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final InputBorder? errorBorder;
  final InputBorder? focusedErrorBorder;

  const CustomTextField({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.readOnly = false,
    this.enabled = true,
    this.maxLength,
    this.maxLines = 1,
    this.focusNode,
    this.contentPadding,
    this.onChanged,
    this.onFieldSubmitted,
    this.validator,
    this.textInputAction,
    this.inputFormatters,
    this.onTap,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.errorBorder,
    this.focusedErrorBorder,
    this.style,
    this.hintStyle,
    this.fillColor,
    this.filled = false,
    this.obscuringCharacter = '*',
    this.prefixIconColorFilter,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: AppColors.c02537B,
      style:
          style ??
          TextFontStyle.headline14w500c61BBFFPoppins.copyWith(
            color: AppColors.c02537B,
          ),
      obscuringCharacter: obscuringCharacter,

      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      readOnly: readOnly,
      enabled: enabled,
      maxLength: maxLength,
      maxLines: maxLines,
      focusNode: focusNode,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      validator: validator,
      textInputAction: textInputAction ?? TextInputAction.next,
      inputFormatters: inputFormatters,
      onTap: onTap,
      decoration: InputDecoration(
        hintStyle:
            hintStyle ??
            TextFontStyle.headline14w400c414042Poppins.copyWith(
              color: AppColors.cA5A5A5,
              fontSize: 14.sp,
            ),
        fillColor: fillColor ?? AppColors.cF8F8F8,
        filled: filled,
        labelText: labelText,
        hintText: hintText,
        helperText: helperText,
        errorStyle: TextFontStyle.headline14w500c61BBFFPoppins.copyWith(
          color: AppColors.cFF0000,
          fontSize: 9.sp,
        ),
        errorText: errorText,
        prefixIcon: prefixIcon != null
            ? Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Image.asset(
                  prefixIcon!,
                  width: 20.w,
                  height: 20.h,
                  color: Colors.black45,
                  fit: BoxFit.contain,
                ),
              )
            : null,
        suffixIcon: suffixIcon,
        contentPadding:
            contentPadding ??
            EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),

        border:
            border ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.cDDDDDD, width: 1.w),
            ),

        enabledBorder: // done
            enabledBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.cDDDDDD, width: 1.w),
            ),
        focusedBorder:
            focusedBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.sp),
              borderSide: BorderSide(color: AppColors.c02537B, width: 1.w),
            ),
        errorBorder:
            errorBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.sp),
              borderSide: BorderSide(color: AppColors.cFF0000, width: 1.w),
            ),
      ),
    );
  }
}
