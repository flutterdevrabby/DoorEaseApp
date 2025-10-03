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


class Step5 extends StatefulWidget {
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

  Step5({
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
  });

  @override
  State<Step5> createState() => _Step5State();
}

class _Step5State extends State<Step5> {
  final _strikeController = TextEditingController();
  final _topController = TextEditingController();
  final _holeController = TextEditingController();
  final _thresholdController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    _strikeController.dispose();
    _topController.dispose();
    _holeController.dispose();
    _thresholdController.dispose();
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
          hoverColor: Colors.transparent,
          focusColor: Colors.transparent,
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Step 5 : Strike & Threshold Details",
                  style: TextFontStyle.headline16w500cFFFFFFPoppins
                      .copyWith(color: AppColors.c1B243B),
                ),
                UIHelper.verticalSpace(24.h),
                Center(
                  child: Image.asset(
                    Assets.images.strike.path,
                    width: 230.w,
                  ),
                ),
                UIHelper.verticalSpace(33.h),
                Text(
                  "Strike Size (I)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  inputType: TextInputType.number,
                  controller: _strikeController,
                  hintText: "Enter the strike size",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Strike Size Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Top of Strike (J)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  controller: _topController,
                  hintText: "Enter the top-of-strike size",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Top Strike Size Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "C/L Strike Hole (K)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  controller: _holeController,
                  hintText: "Enter the centerline of the strike hole.",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Strike Hole Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Threshold Height (L)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  inputType: TextInputType.number,
                  controller: _thresholdController,
                  hintText: "Enter the threshold height",
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Threshold Height Required";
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
                          FocusScope.of(context).unfocus();

                          NavigationService.navigateToWithArgs(Routes.step6, {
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
                            'strikeSize': _strikeController.text.trim(),
                            'topStrick': _topController.text.trim(),
                            'strickhole': _holeController.text.trim(),
                            'thresholdHeight': _thresholdController.text.trim(),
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
