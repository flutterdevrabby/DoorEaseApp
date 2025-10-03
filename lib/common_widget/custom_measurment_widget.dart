import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/text_font_style.dart';
import '../gen/assets.gen.dart';
import '../gen/colors.gen.dart';
import '../helpers/ui_helpers.dart';


class CustomMeasurementWidget extends StatelessWidget {
  final VoidCallback onTap;
  final String titile;
  final String subtitile;
  const CustomMeasurementWidget({
    super.key,
    required this.titile,
    required this.subtitile,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.sp),
        decoration: BoxDecoration(
            border: Border.all(color: AppColors.cEAECEF),
            borderRadius: BorderRadius.circular(6.r)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SvgPicture.asset(
                  Assets.icons.doorMeasureIcon,
                  width: 40.w,
                ),
                UIHelper.horizontalSpace(10.w),
              ],
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titile,
                    style: TextFontStyle.headline13w400c393939Poppins,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  Text(
                    subtitile,
                    style: TextFontStyle.headline12w400cA5A5A5Poppins
                        .copyWith(color: AppColors.cAAAAAA),
                  )
                ],
              ),
            ),
            SvgPicture.asset(
              Assets.icons.homeArrow,
              width: 20.w,
            )
          ],
        ),
      ),
    );
  }
}
