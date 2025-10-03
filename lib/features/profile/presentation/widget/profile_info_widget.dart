import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';


class ProfileInfoWidget extends StatelessWidget {
  final String icon;
  final String titile;
  final VoidCallback onTap;
  const ProfileInfoWidget({
    super.key,
    required this.icon,
    required this.titile,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Row(
            children: [
              SvgPicture.asset(
                icon,
                width: 20.w,
              ),
              UIHelper.horizontalSpace(6.w),
              Text(
                titile,
                style: TextFontStyle.headline14w400c414042Poppins
                    .copyWith(color: AppColors.c4F4F4F),
              ),
            ],
          ),
          Spacer(),
          SvgPicture.asset(
            Assets.icons.arrowLeft,
            width: 16.w,
          )
        ],
      ),
    );
  }
}
