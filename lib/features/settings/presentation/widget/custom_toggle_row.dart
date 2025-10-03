import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_switch/flutter_switch.dart';

import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';


class CustomToggleRow extends StatelessWidget {
  final String title;
  final String iconPath;
  final bool value;
  final ValueChanged<bool> onChanged;

  const CustomToggleRow({
    super.key,
    required this.title,
    required this.iconPath,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              iconPath,
              width: 16.w,
            ),
            UIHelper.horizontalSpace(6.w),
            Text(
              title,
              style: TextFontStyle.headline14w400c414042Poppins
                  .copyWith(color: AppColors.c12151A),
            ),
          ],
        ),
        FlutterSwitch(
          width: 36.w,
          height: 20.h,
          toggleSize: 13.h,
          value: value,
          inactiveColor: AppColors.cE5E7EB,
          activeColor: AppColors.allPrimaryColor,
          onToggle: onChanged,
        ),
      ],
    );
  }
}
