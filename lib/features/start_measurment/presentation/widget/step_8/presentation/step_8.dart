// ignore_for_file: must_be_immutable

import 'dart:developer';
import 'dart:io';

import 'package:door_manage_app/helpers/loading_helper.dart';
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
import '../../../../../../networks/api_access.dart';

class Step8 extends StatefulWidget {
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

  final String doorThinkness;
  final String rabbet;
  final String stopHeight;
  final String hingeBrackset;

  Step8({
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
    required this.doorThinkness,
    required this.rabbet,
    required this.stopHeight,
    required this.hingeBrackset,
  });

  @override
  State<Step8> createState() => _Step8State();
}

class _Step8State extends State<Step8> {
  final _jampController = TextEditingController();
  final _jampthinknessController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    _jampController.dispose();
    _jampthinknessController.dispose();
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
                  "Step 8 : Jamb Size",
                  style: TextFontStyle.headline16w500cFFFFFFPoppins
                      .copyWith(color: AppColors.c1B243B),
                ),
                UIHelper.verticalSpace(24.h),
                Center(
                  child: Image.asset(
                    Assets.images.jampSize.path,
                    width: 230.w,
                  ),
                ),
                UIHelper.verticalSpace(33.h),
                Text(
                  "Jamb Depth (T)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  controller: _jampController,
                  inputType: TextInputType.number,
                  hintText: "Enter the jamb depth size",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Jamb Depth Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Jamb Thickness (U)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  inputType: TextInputType.number,
                  controller: _jampthinknessController,
                  hintText: "Enter the top-of-strike size",
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Jamb Thickness Required";
                    }
                    return null;
                  },
                ),
                // Text(
                //   "Jamb Thickness (U)",
                //   style: TextFontStyle.headline14w500c61BBFFPoppins
                //       .copyWith(color: AppColors.c12151A),
                // ),
                // UIHelper.verticalSpace(8.h),
                // CustomFormField(
                //   controller: _jampthinknessController,
                //   hintText: "Enter the top-of-strike size",
                // ),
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
                          saveMeasurementRx
                              .saveMeasurement(
                                doorName: widget.doorName,
                                floorNumber: widget.floorNumber,
                                buildingName: widget.buildingName,
                                buildingLocation: widget.buildingLocation,
                                notes: widget.notes ?? "",
                                swingA: widget.doorSwing,
                                widthB: widget.openingWidth,
                                heightC: widget.openingHeight,
                                hingeD: widget.hinge,
                                firstHingeE: widget.firstHingSize,
                                secondHingeF: widget.secondHingSize,
                                thirdHingeG: widget.thirdHingSize,
                                fourthHingeH: widget.fourHingSize,
                                strikeI: widget.strikeSize,
                                topStrikeJ: widget.topStrick,
                                strikeHoleK: widget.strickhole,
                                thresholdL: widget.thresholdHeight,
                                frameM: widget.frame,
                                thicknessO: widget.doorThinkness,
                                hardwareRabbetP: widget.rabbet,
                                stopHeightQ: widget.stopHeight,
                                hingeBacksetR: widget.hingeBrackset,
                                jambDepthT: _jampController.text.trim(),
                                jambThicknessU:
                                    _jampthinknessController.text.trim(),
                                imageUrl: File(
                                  widget.doorpic!.path,
                                ),
                                file: widget.floorPlan != null
                                    ? File(widget.floorPlan!.path)
                                    : null,
                              )
                              .waitingForSucess()
                              .then((success) async {
                            if (success) {
                              log("Created id is ======> ${saveMeasurementRx.id}");
                              getMeasurementDetailsRx.getMeasurementDetails(
                                  id: saveMeasurementRx.id!);
                              NavigationService.navigateToWithArgs(
                                Routes.measurmentDetailsScreen,
                                {
                                  'id': saveMeasurementRx.id!,
                                },
                              );
                              // NavigationService.navigateToReplacementUntil(
                              //     Routes.navigationBarScreen);
                            }
                          });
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
                          "Save",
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
