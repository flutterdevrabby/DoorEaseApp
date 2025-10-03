import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';


import '../../../../common_widget/custom_button.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';

class CongratulationScreen extends StatefulWidget {
  const CongratulationScreen({super.key});

  @override
  State<CongratulationScreen> createState() => _CongratulationScreenState();
}

class _CongratulationScreenState extends State<CongratulationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title: GestureDetector(
          onTap: () {
            NavigationService.goBack;
          },
          child: SvgPicture.asset(
            Assets.icons.arrowBackIcon,
            width: 24.w,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          children: [
            Image.asset(Assets.images.congratulations2.path),
            UIHelper.verticalSpace(32.h),
            Text(
              "Congratulations!",
              style: TextFontStyle.headline24w600c00121Aoppins,
            ),
            Text(
              "You have successfully Create your account to this App",
              style: TextFontStyle.headline16w400c797878Poppins,
              textAlign: TextAlign.center,
            ),
            UIHelper.verticalSpace(80.h),
            CustomButton(
              onTap: () {
                NavigationService.navigateToReplacementUntil(
                    Routes.navigationBarScreen);
              },
              btnName: "Go to Home",
              textStaus: false,
            )
          ],
        ),
      ),
    );
  }
}
