import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../common_widget/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';


class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 55.h),
        child: const CustomAppbar(
          apptitle: 'Contact Us',
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Column(
          children: [
            CustomContactWidget(
              icon: Assets.icons.call,
              titile: 'Customer Support Number',
              subtitile: '+1 (800) 555-0123',
            ),
            UIHelper.verticalSpace(10.h),
            CustomContactWidget(
              icon: Assets.icons.sms,
              titile: 'Email Us',
              subtitile: 'support@doormeasure.com',
            ),
            UIHelper.verticalSpace(10.h),
            CustomContactWidget(
              icon: Assets.icons.location,
              titile: 'Visit Us',
              subtitile:
                  '123 Measurement Street, San Francisco\nMon-Fri: 9:00 AM - 6:00 PM',
            ),
            UIHelper.verticalSpace(32.h),
            Text(
              "App version 2.5.0",
              style: TextFontStyle.headline12w400cA5A5A5Poppins
                  .copyWith(color: AppColors.c828282),
            )
          ],
        ),
      ),
    );
  }
}

class CustomContactWidget extends StatelessWidget {
  final String icon;
  final String titile;
  final String subtitile;
  const CustomContactWidget({
    super.key,
    required this.icon,
    required this.titile,
    required this.subtitile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.sp),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6.r),
          border: Border.all(color: AppColors.cF3F4F6)),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.sp),
            decoration:
                BoxDecoration(color: AppColors.cEBF2F5, shape: BoxShape.circle),
            child: SvgPicture.asset(
              icon,
              width: 20.w,
            ),
          ),
          UIHelper.horizontalSpace(12.h),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titile,
                  style: TextFontStyle.headline16w500cFFFFFFPoppins
                      .copyWith(color: AppColors.c1B1F3B),
                ),
                Text(
                  subtitile,
                  style: TextFontStyle.headline12w400cA5A5A5Poppins
                      .copyWith(color: AppColors.c02537B),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
