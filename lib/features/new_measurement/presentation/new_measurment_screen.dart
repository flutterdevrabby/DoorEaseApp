import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../common_widget/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import 'widget/custom_information_widget.dart';
import 'widget/custom_start_button_widget.dart';


class NewMeasurmentScreen extends StatefulWidget {
  const NewMeasurmentScreen({super.key});

  @override
  State<NewMeasurmentScreen> createState() => _NewMeasurmentScreenState();
}

class _NewMeasurmentScreenState extends State<NewMeasurmentScreen> {
  final List<String> data = [
    "Once submitted, measurements cannot be changed, so double-check all entries.",
    "Choose your unit — inches or centimeters — from the settings before starting.",
    "Measure width, height, and hinge positions from multiple points.",
    "For uneven frames, use the smallest measurement.",
    "Identify the door swing using the Handing Diagram.",
    "Refer to the provided diagrams for frame types, strike positions, and threshold details to avoid errors.",
  ];
  final List<Map<String, String>> items = [
    {"title": "• Door Swing", "image": Assets.images.doorSwing.path},
    {
      "title": "• Existing Frame Opening - Single Door",
      "image": Assets.images.signleDoor.path
    },
    {"title": "• Door Casing", "image": Assets.images.doorCasing.path},
    {"title": "• Single Rabbet Frame", "image": Assets.images.rabikFrame.path},
    {"title": "• Double Rabbet Frame", "image": Assets.images.rabikFrame.path},
    {"title": "• Opening Sizing Name", "image": Assets.images.sizeName.path},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 55.h),
        child: const CustomAppbar(
          apptitle: 'New Measurement',
          showaction: true,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(20.h),
            Container(
              padding: EdgeInsets.all(16.sp),
              decoration: BoxDecoration(
                color: AppColors.cF0F9FF,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        Assets.icons.infoIcon3,
                        width: 18.w,
                      ),
                      UIHelper.horizontalSpace(8.w),
                      Text(
                        "Key Instructions",
                        style: TextFontStyle.headline16w500cFFFFFFPoppins
                            .copyWith(color: AppColors.c02537B),
                      )
                    ],
                  ),
                  UIHelper.verticalSpace(8.h),
                  Text(
                    "Please follow these instructions carefully to ensure precise measurements for your door:",
                    style: TextFontStyle.headline12w400cA5A5A5Poppins
                        .copyWith(color: AppColors.c494949),
                  ),
                  UIHelper.verticalSpace(12.h),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      return CustomInformationWidget(
                        titile: data[index],
                      );
                    },
                  ),
                ],
              ),
            ),
            UIHelper.verticalSpace(20.h),
            CustomStartButtonWIdget(
              onTap: () {
                NavigationService.navigateTo(Routes.step1);
              },
            ),
            UIHelper.verticalSpace(40.h),
            Text(
              "Measuring Form Door Information:",
              style: TextFontStyle.headline16w500cFFFFFFPoppins
                  .copyWith(color: AppColors.c1B1F3B),
            ),
            UIHelper.verticalSpace(24.h),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (context, index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      items[index]['title']!,
                      style:
                          TextFontStyle.headline12w400cA5A5A5Poppins.copyWith(
                        color: AppColors.c000000,
                      ),
                    ),
                    UIHelper.verticalSpace(20.h),
                    Image.asset(items[index]['image']!),
                    UIHelper.verticalSpace(40.h),
                  ],
                );
              },
            ),
            UIHelper.verticalSpace(20.h)
          ],
        ),
      ),
    );
  }
}
