import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common_widget/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';


class MeasurmentSubmissionScreen extends StatefulWidget {
  const MeasurmentSubmissionScreen({super.key});

  @override
  State<MeasurmentSubmissionScreen> createState() =>
      _MeasurmentSubmissionScreenState();
}

class _MeasurmentSubmissionScreenState
    extends State<MeasurmentSubmissionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 55.h),
        child: CustomAppbar(
          apptitle: 'Measurement ',
          showaction: true,
          pressActionIcon: () {
            // _popupItem();
          },
          showleading: false,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                Assets.images.submission.path,
                height: 144.h,
                width: 181.w,
              ),
            ),
            UIHelper.verticalSpace(8.h),
            Text("Measurement Submitted!",
                style: TextFontStyle.headline16w500cFFFFFFPoppins
                    .copyWith(color: AppColors.c3A3A3A)),
            UIHelper.verticalSpace(10.h),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                text:
                    "Thank you for submitting your measurements! Our team will review them shortly. We’ll reach out to you via email or notification soon. If you have urgent questions, feel free to ",
                style: TextFontStyle.headline12w400cA5A5A5Poppins
                    .copyWith(color: AppColors.c555555),
                children: [
                  TextSpan(
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        NavigationService.navigateTo(Routes.contactUsScreen);
                      },
                    text: "contact us",
                    style: TextFontStyle.headline12w400cA5A5A5Poppins.copyWith(
                        color: AppColors.allPrimaryColor,
                        decoration: TextDecoration.underline),
                  ),
                  TextSpan(
                    text: " for the next steps.",
                    style: TextFontStyle.headline12w400cA5A5A5Poppins
                        .copyWith(color: AppColors.c555555),
                  )
                ],
              ),
            ),
            UIHelper.verticalSpace(40.h),
            GestureDetector(
              onTap: () {
                NavigationService.navigateTo(Routes.navigationBarScreen);
              },
              child: Text(
                "Go Back Home",
                style: TextFontStyle.headline12w500c02537BPoppins.copyWith(
                    color: AppColors.allPrimaryColor,
                    decoration: TextDecoration.underline),
              ),
            )
          ],
        ),
      ),
    );
  }
}
