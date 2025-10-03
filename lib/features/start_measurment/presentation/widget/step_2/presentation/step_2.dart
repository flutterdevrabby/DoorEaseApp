import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../common_widget/custom_appbar.dart';
import '../../../../../../common_widget/custom_dropdown_button.dart';
import '../../../../../../constants/text_font_style.dart';
import '../../../../../../gen/assets.gen.dart';
import '../../../../../../gen/colors.gen.dart';
import '../../../../../../helpers/all_routes.dart';
import '../../../../../../helpers/navigation_service.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../helpers/ui_helpers.dart';


// ignore: must_be_immutable
class Step2 extends StatefulWidget {
  final String doorName;
  final String floorNumber;
  final String buildingName;
  final String buildingLocation;
  String? notes;
  XFile? doorpic;
  XFile? floorPlan;

  Step2({
    super.key,
    required this.doorName,
    required this.floorNumber,
    required this.buildingName,
    required this.buildingLocation,
    this.notes,
    this.doorpic,
    this.floorPlan,
  });

  @override
  State<Step2> createState() => _Step2State();
}

class _Step2State extends State<Step2> {
  String? side;

  List<String> sides = ["RH", "LH", "RHR", "LHR"];
  @override
  Widget build(BuildContext context) {
    log("this is door pic:${widget.doorpic}");
    // log("this is file name${widget.filePath}");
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
              "Step 2 : Select Door Swing",
              style: TextFontStyle.headline16w500cFFFFFFPoppins
                  .copyWith(color: AppColors.c1B243B),
            ),
            UIHelper.verticalSpace(56.h),
            Image.asset(Assets.images.doorSwing.path),
            UIHelper.verticalSpace(32.h),
            Text(
              "Select Swing (A)",
              style: TextFontStyle.headline14w500c61BBFFPoppins
                  .copyWith(color: AppColors.c12151A),
            ),
            UIHelper.verticalSpace(8.h),
            CustomDropdown(
              selectedValue: side,
              hintText: 'Select Swing',
              items: List.generate(
                sides.length,
                (index) => sides[index],
              ),
              onChanged: (value) {
                setState(() {
                  side = value;
                  // log("Side is $side");
                });
              },
              backgroundColor: Colors.transparent,
              isBorder: true,
            ),
            // UIHelper.verticalSpace(340.h),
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
                    if (side == null || side!.isEmpty) {
                      ToastUtil.showLongToast(
                          "Please select a door swing option.");
                      return;
                    }

                    NavigationService.navigateToWithArgs(
                      Routes.step3,
                      {
                        'doorName': widget.doorName,
                        'floorNumber': widget.floorNumber,
                        'buildingName': widget.buildingName,
                        'buildingLocation': widget.buildingLocation,
                        'notes': widget.notes,
                        'doorSwing': side,
                        'doorPic': widget.doorpic,
                        'floorPlan': widget.floorPlan,
                      },
                    );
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
            UIHelper.verticalSpace(20.h),
          ],
        ),
      ),
    );
  }
}
