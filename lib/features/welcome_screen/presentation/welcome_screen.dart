import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common_widget/custom_button.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';


class WellComeScreen extends StatefulWidget {
  const WellComeScreen({super.key});

  @override
  State<WellComeScreen> createState() => _WellComeScreenState();
}

class _WellComeScreenState extends State<WellComeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // appBar: AppBar(
        //   automaticallyImplyLeading: false,
        //   backgroundColor: Colors.white,
        //   title: GestureDetector(
        //     onTap: () {
        //       NavigationService.goBack;
        //     },
        //     child: SvgPicture.asset(
        //       Assets.icons.arrowBackIcon,
        //       width: 24.w,
        //     ),
        //   ),
        // ),
        body: SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Column(
        children: [
          UIHelper.verticalSpace(28.h),
          Center(
            child: Image.asset(
              Assets.images.globalImg.path,
              height: 140.h,
            ),
          ),
          UIHelper.verticalSpace(24.h),
          Center(
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                text: "Welcome to",
                style: TextFontStyle.headline24w600c00121Aoppins,
                children: [
                  TextSpan(
                    text: " Door",
                    style: TextFontStyle.headline24w600c00121Aoppins.copyWith(
                      color: AppColors.c61BBFF,
                    ),
                  ),
                  TextSpan(
                    text: "way",
                    style: TextFontStyle.headline24w600c00121Aoppins.copyWith(
                      color: AppColors.c02537B,
                    ),
                  )
                ],
              ),
            ),
          ),
          UIHelper.verticalSpace(10.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Text(
              "Your perfect door fit starts here. Easily and accurately measure your door with precision to get the best results for a flawless fit.",
              style: TextFontStyle.headline14w400c414042Poppins
                  .copyWith(color: AppColors.c797878),
              textAlign: TextAlign.center,
            ),
          ),
          UIHelper.verticalSpace(80.h),
          CustomButton(
            onTap: () {
              NavigationService.navigateToReplacementUntil(
                Routes.createAccountScreen,
              );
            },
            btnName: "Create Account",
            textStaus: false,
          ),
          UIHelper.verticalSpace(16.h),
          CustomButton(
            borderBg: false,
            status: false,
            onTap: () {
              NavigationService.navigateToReplacementUntil(
                Routes.loginScreen,
              );
            },
            btnName: "Login Your Account",
          )
        ],
      ),
    ));
  }
}
