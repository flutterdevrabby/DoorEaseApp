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


// ignore: must_be_immutable
class Step4 extends StatefulWidget {
  Step4({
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
  });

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

  @override
  State<Step4> createState() => _Step4State();
}

class _Step4State extends State<Step4> {
  final _firstController = TextEditingController();
  final _secondController = TextEditingController();
  final _thirdController = TextEditingController();
  final _fourController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    _firstController.dispose();
    _secondController.dispose();
    _thirdController.dispose();
    _fourController.dispose();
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
        physics: BouncingScrollPhysics(),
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
                  "Step 4 : Hinge Details",
                  style: TextFontStyle.headline16w500cFFFFFFPoppins
                      .copyWith(color: AppColors.c1B243B),
                ),
                UIHelper.verticalSpace(24.h),
                Center(
                  child: Image.asset(
                    Assets.images.hingeSize.path,
                    width: 230.w,
                  ),
                ),
                UIHelper.verticalSpace(33.h),
                Text(
                  "First Hinge Measurement (E)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  inputType: TextInputType.number,
                  controller: _firstController,
                  hintText:
                      "Enter measurement from the top of the door of first hinge",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "First Hinge Measurement Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Second Hinge Measurement (F)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  inputType: TextInputType.number,
                  controller: _secondController,
                  hintText: "Enter the second hinge measurement",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Second Hinge Measurement Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Third Hinge Measurement (G) (if applicable)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  inputType: TextInputType.number,
                  controller: _thirdController,
                  hintText: "Enter the third hinge measurement",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Third Hinge Measurement Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Fourth Hinge Measurement (H)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  inputType: TextInputType.number,
                  controller: _fourController,
                  hintText: "Enter the fourth hinge measurement",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Fouth Hinge Measurement Required";
                    }
                    return null;
                  },
                  textInputAction: TextInputAction.done,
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
                          vertical: 8.h,
                          horizontal: 30.w,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.allPrimaryColor),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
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
                            Routes.step5,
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
                              'firstHingSize': _firstController.text.trim(),
                              'secondHingSize': _secondController.text.trim(),
                              'thirdHingSize': _thirdController.text.trim(),
                              'fourHingSize': _fourController.text.trim(),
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
