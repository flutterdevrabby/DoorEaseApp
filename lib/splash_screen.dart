import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'constants/text_font_style.dart';
import 'gen/assets.gen.dart';
import 'gen/colors.gen.dart';
import 'helpers/ui_helpers.dart';



class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Spacer(),
          Container(
            alignment: Alignment.center,
            padding: EdgeInsets.all(40.sp),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.cF0F5F7,
              // image: DecorationImage(
              //   fit: BoxFit.cover,
              //   image: AssetImage(
              //     Assets.images.splash2.path,
              //   ),
              // ),
            ),
            child: Image.asset(
              Assets.images.splash2.path,
              width: 65.w,
              height: 71.h,
            ),
          ),
          UIHelper.verticalSpace(20.h),
          Center(child: SvgPicture.asset(Assets.icons.splashIcon)),
          Spacer(),
          Center(
            child: Text(
              "Precise Door Measurements",
              style: TextFontStyle.headline14w400c414042Poppins
                  .copyWith(color: AppColors.c414042),
            ),
          ),
          UIHelper.verticalSpace(50.h)
        ],
      ),
    );
  }
}
