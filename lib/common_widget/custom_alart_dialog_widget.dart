import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/text_font_style.dart';
import '../gen/colors.gen.dart';
import '../helpers/navigation_service.dart';
import '../helpers/ui_helpers.dart';


class CustomAlartDialogWidget extends StatelessWidget {
  const CustomAlartDialogWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
      ),
      insetPadding: const EdgeInsets.all(16),
      contentPadding: EdgeInsets.zero,
      content: Container(
        padding: EdgeInsets.symmetric(vertical: 26.h),
        child: Padding(
          padding: EdgeInsets.all(12.sp),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Are you sure you want to delete your account?",
                style: TextFontStyle.headline16w400c797878Poppins
                    .copyWith(color: AppColors.c292D32),
                textAlign: TextAlign.center,
              ),
              UIHelper.verticalSpace(20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomAlartDialogButtonWidget(
                    titile: 'No',
                    borderColor: AppColors.c7B7B7B,
                    textStyle: TextFontStyle.headline12w500c02537BPoppins
                        .copyWith(color: AppColors.c7B7B7B),
                    backgroundColor: Colors.transparent,
                    onTap: () {
                      NavigationService.goBack;
                    },
                  ),
                  UIHelper.horizontalSpace(50.w),
                  CustomAlartDialogButtonWidget(
                    titile: 'Yes',
                    borderColor: Colors.transparent,
                    textStyle: TextFontStyle.headline12w500c02537BPoppins
                        .copyWith(color: AppColors.cFFFFFF),
                    backgroundColor: AppColors.allPrimaryColor,
                    onTap: () {},
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class CustomAlartDialogButtonWidget extends StatelessWidget {
  final String titile;
  final Color borderColor;
  final Color backgroundColor;
  final TextStyle textStyle;
  final VoidCallback onTap;

  const CustomAlartDialogButtonWidget({
    super.key,
    required this.titile,
    required this.borderColor,
    required this.textStyle,
    required this.backgroundColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 21.w),
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: Text(titile, style: textStyle),
      ),
    );
  }
}
