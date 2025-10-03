import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../model/settings_response.dart';


class CustomMeasureWidget extends StatelessWidget {
  final Data data;
  const CustomMeasureWidget({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              Assets.icons.measureIcon,
              width: 16.w,
            ),
            UIHelper.horizontalSpace(6.w),
            Text(
              "Measurement Units",
              style: TextFontStyle.headline14w400c414042Poppins
                  .copyWith(color: AppColors.c12151A),
            ),
          ],
        ),
        Row(
          children: [
            Text(
              data.measurementUnit ?? "",
              style: TextFontStyle.headline12w400cA5A5A5Poppins
                  .copyWith(color: AppColors.c6B7280),
            ),
            UIHelper.horizontalSpace(6.w),
            SvgPicture.asset(
              Assets.icons.arrow,
              width: 16.w,
            ),
          ],
        )
      ],
    );
  }
}
