// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';


import '../../../../../../common_widget/custom_appbar.dart';
import '../../../../../../common_widget/custom_form_field.dart';
import '../../../../../../constants/text_font_style.dart';
import '../../../../../../gen/assets.gen.dart';
import '../../../../../../gen/colors.gen.dart';
import '../../../../../../helpers/all_routes.dart';
import '../../../../../../helpers/navigation_service.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../helpers/ui_helpers.dart';

class SingleRabbetStepScreen extends StatefulWidget {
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
  final String frame;
  SingleRabbetStepScreen({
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
    required this.frame,
  });

  @override
  State<SingleRabbetStepScreen> createState() => _SingleRabbetStepScreenState();
}

class _SingleRabbetStepScreenState extends State<SingleRabbetStepScreen> {
  final _doorthickness = TextEditingController();
  final _hardwareRabbetController = TextEditingController();
  final _stopHeight = TextEditingController();
  final _hingeBacksetController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    _doorthickness.dispose();
    _hardwareRabbetController.dispose();
    _stopHeight.dispose();
    _hingeBacksetController.dispose();
  }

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
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
        child: InkWell(
          highlightColor: Colors.transparent,
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Step 7 : Single Rabbet Frame",
                  style: TextFontStyle.headline16w500cFFFFFFPoppins
                      .copyWith(color: AppColors.c1B243B),
                ),
                UIHelper.verticalSpace(24.h),
                Center(
                  child: Image.asset(
                    Assets.images.group38062.path,
                    width: 230.w,
                  ),
                ),
                UIHelper.verticalSpace(33.h),
                Text(
                  "Door Thickness (O)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  controller: _doorthickness,
                  inputType: TextInputType.number,
                  hintText: "Enter the door thickness",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Door Thickness Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Hardware Rabbet (P)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  controller: _hardwareRabbetController,
                  hintText: "Enter the hardware rabbet",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Hardware Rabbet Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Stop Height (Q)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  inputType: TextInputType.number,
                  controller: _stopHeight,
                  hintText: "Enter the stop height",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Stop Height Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Hinge Backset (R)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  controller: _hingeBacksetController,
                  hintText: "Enter the hinge backset",
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Hinge Backset Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        NavigationService.goBack;
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: 8.h, horizontal: 30.w),
                        decoration: BoxDecoration(
                            border:
                                Border.all(color: AppColors.allPrimaryColor),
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
                        if (_formKey.currentState!.validate()) {
                          NavigationService.navigateToWithArgs(
                            Routes.step8,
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
                              'frame': widget.frame,
                              'doorThinkness': _doorthickness.text.trim(),
                              'rabbet': _hardwareRabbetController.text.trim(),
                              'stopHeight': _stopHeight.text.trim(),
                              'hingeBrackset':
                                  _hingeBacksetController.text.trim(),
                            },
                          );
                        } else {
                          ToastUtil.showLongToast(
                            "Fillup all the required information",
                          );
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: 8.h, horizontal: 30.w),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
