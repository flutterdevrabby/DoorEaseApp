import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';


class CustomInformationWidget extends StatelessWidget {
  final String titile;
  const CustomInformationWidget({
    super.key,
    required this.titile,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 4.h),
            child: SvgPicture.asset(
              Assets.icons.done,
              width: 15.w,
            ),
          ),
          UIHelper.horizontalSpace(4.w),
          Expanded(
            child: Text(
              titile,
              style: TextFontStyle.headline12w400cA5A5A5Poppins
                  .copyWith(color: AppColors.c494949),
            ),
          ),
        ],
      ),
    );
  }
}