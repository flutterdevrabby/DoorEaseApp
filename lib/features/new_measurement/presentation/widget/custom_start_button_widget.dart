import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';


class CustomStartButtonWIdget extends StatelessWidget {
  final VoidCallback onTap;
  const CustomStartButtonWIdget({
    super.key, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
            color: AppColors.allPrimaryColor,
            borderRadius: BorderRadius.circular(12.r)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              Assets.icons.add1,
              width: 20.w,
            ),
            UIHelper.horizontalSpace(7.w),
            Text(
              "Start Measurement Door",
              style: TextFontStyle.headline16w500cFFFFFFPoppins,
            )
          ],
        ),
      ),
    );
  }
}
