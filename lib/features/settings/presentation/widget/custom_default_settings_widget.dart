
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';


class CustomDefaultSettingsWidget extends StatelessWidget {
  final String titile;
  final String icon;
  final String subtitile;
  const CustomDefaultSettingsWidget({
    super.key,
    required this.titile,
    required this.icon,
    required this.subtitile,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              icon,
              width: 16.w,
            ),
            UIHelper.horizontalSpace(6.w),
            Text(
              titile,
              style: TextFontStyle.headline14w400c414042Poppins
                  .copyWith(color: AppColors.c12151A),
            ),
          ],
        ),
        Text(
          subtitile,
          style: TextFontStyle.headline12w400cA5A5A5Poppins
              .copyWith(color: AppColors.c6B7280),
        ),
      ],
    );
  }
}
