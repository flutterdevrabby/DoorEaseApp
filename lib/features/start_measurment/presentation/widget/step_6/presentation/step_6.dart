// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';


import '../../../../../../common_widget/custom_appbar.dart';
import '../../../../../../common_widget/custom_dropdown_button.dart';
import '../../../../../../constants/text_font_style.dart';
import '../../../../../../gen/colors.gen.dart';
import '../../../../../../helpers/all_routes.dart';
import '../../../../../../helpers/navigation_service.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../helpers/ui_helpers.dart';

class Step6 extends StatefulWidget {
  final String doorName;
  final String floorNumber;
  final String buildingName;
  final String buildingLocation;
  String? notes;
  XFile? doorpic;
  XFile? floorPlan;
  final String doorSwing;
  final String openingWidth;
  final String openingHeight;
  final String hinge;

  final String firstHingSize;
  final String secondHingSize;
  final String thirdHingSize;
  final String fourHingSize;

  final String strikeSize;
  final String topStrick;
  final String strickhole;
  final String thresholdHeight;

  Step6({
    super.key,
    required this.doorName,
    required this.floorNumber,
    required this.buildingName,
    required this.buildingLocation,
    this.notes,
    this.doorpic,
    this.floorPlan,
    required this.doorSwing,
    required this.openingWidth,
    required this.openingHeight,
    required this.hinge,
    required this.firstHingSize,
    required this.secondHingSize,
    required this.thirdHingSize,
    required this.fourHingSize,
    required this.strikeSize,
    required this.topStrick,
    required this.strickhole,
    required this.thresholdHeight,
  });

  @override
  State<Step6> createState() => _Step6State();
}

class _Step6State extends State<Step6> {
  String? frame;

  List<String> frames = [
    "Single Rabbet Frame",
    "Double Rabbet Frame",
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
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Step 6 : Select Rabbet Frame",
              style: TextFontStyle.headline16w500cFFFFFFPoppins
                  .copyWith(color: AppColors.c1B243B),
            ),
            UIHelper.verticalSpace(40.h),
            Text(
              "Select Frame",
              style: TextFontStyle.headline14w500c61BBFFPoppins
                  .copyWith(color: AppColors.c12151A),
            ),
            UIHelper.verticalSpace(8.h),
            CustomDropdown(
              selectedValue: frame,
              hintText: 'Select Frame',
              items: List.generate(
                frames.length,
                (index) => frames[index],
              ),
              onChanged: (value) {
                setState(() {
                  frame = value;
                });
              },
              backgroundColor: Colors.transparent,
              isBorder: true,
            ),
            // UIHelper.verticalSpace(465.h),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    NavigationService.goBack;
                  },
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(vertical: 8.h, horizontal: 30.w),
                    decoration: BoxDecoration(
                        border: Border.all(color: AppColors.allPrimaryColor),
                        borderRadius: BorderRadius.circular(6.r)),
                    child: Text(
                      "Back",
                      style: TextFontStyle.headline14w400c414042Poppins
                          .copyWith(color: AppColors.allPrimaryColor),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    if (frame == null || frame!.isEmpty) {
                      ToastUtil.showLongToast(
                        "Please select a door swing option.",
                      );
                      return;
                    }
                    if (frame == "Double Rabbet Frame") {
                      NavigationService.navigateToWithArgs(
                        Routes.step7,
                        {
                          'doorName': widget.doorName,
                          'floorNumber': widget.floorNumber,
                          'buildingName': widget.buildingName,
                          'buildingLocation': widget.buildingLocation,
                          'notes': widget.notes,
                          'doorPic': widget.doorpic,
                          'floorPlan': widget.floorPlan,
                          'doorSwing': widget.doorSwing,
                          'openingWidth': widget.openingWidth,
                          'openingHeight': widget.openingHeight,
                          'hinge': widget.hinge,
                          'firstHingSize': widget.firstHingSize,
                          'secondHingSize': widget.secondHingSize,
                          'thirdHingSize': widget.thirdHingSize,
                          'fourHingSize': widget.fourHingSize,
                          'strikeSize': widget.strikeSize,
                          'topStrick': widget.topStrick,
                          'strickhole': widget.strickhole,
                          'thresholdHeight': widget.thirdHingSize,
                          'frame': frame,
                        },
                      );
                    } else {
                      NavigationService.navigateToWithArgs(
                        Routes.singleRabbetStepScreen,
                        {
                          'doorName': widget.doorName,
                          'floorNumber': widget.floorNumber,
                          'buildingName': widget.buildingName,
                          'buildingLocation': widget.buildingLocation,
                          'notes': widget.notes,
                          'doorPic': widget.doorpic,
                          'floorPlan': widget.floorPlan,
                          'doorSwing': widget.doorSwing,
                          'openingWidth': widget.openingWidth,
                          'openingHeight': widget.openingHeight,
                          'hinge': widget.hinge,
                          'firstHingSize': widget.firstHingSize,
                          'secondHingSize': widget.secondHingSize,
                          'thirdHingSize': widget.thirdHingSize,
                          'fourHingSize': widget.fourHingSize,
                          'strikeSize': widget.strikeSize,
                          'topStrick': widget.topStrick,
                          'strickhole': widget.strickhole,
                          'thresholdHeight': widget.thirdHingSize,
                          'frame': frame,
                        },
                      );
                    }
                  },
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(vertical: 8.h, horizontal: 30.w),
                    decoration: BoxDecoration(
                        color: AppColors.allPrimaryColor,
                        borderRadius: BorderRadius.circular(6.r)),
                    child: Text(
                      "Next",
                      style: TextFontStyle.headline14w400c414042Poppins
                          .copyWith(color: AppColors.cFFFFFF),
                    ),
                  ),
                ),
              ],
            ),

            UIHelper.verticalSpace(16.h),
          ],
        ),
      ),
    );
  }
}
