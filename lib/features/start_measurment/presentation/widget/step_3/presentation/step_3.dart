import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';


import '../../../../../../common_widget/custom_appbar.dart';
import '../../../../../../common_widget/custom_dropdown_button.dart';
import '../../../../../../common_widget/custom_form_field.dart';
import '../../../../../../constants/text_font_style.dart';
import '../../../../../../gen/assets.gen.dart';
import '../../../../../../gen/colors.gen.dart';
import '../../../../../../helpers/all_routes.dart';
import '../../../../../../helpers/navigation_service.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../helpers/ui_helpers.dart';

// ignore: must_be_immutable
class Step3 extends StatefulWidget {
  final String doorName;
  final String floorNumber;
  final String buildingName;
  final String buildingLocation;
  String? notes;
  XFile? doorpic;
  XFile? floorPlan;
  final String doorSwing;

  Step3({
    super.key,
    required this.doorName,
    required this.floorNumber,
    required this.buildingName,
    required this.buildingLocation,
    this.notes,
    this.doorpic,
    this.floorPlan,
    required this.doorSwing,
  });

  @override
  State<Step3> createState() => _Step3State();
}

class _Step3State extends State<Step3> {
  final _widthController = TextEditingController();
  final _heightController = TextEditingController();
  final _sizeController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _widthController.dispose();
    _heightController.dispose();
    _sizeController.dispose();
  }

  String? openingWidth;

  List<String> openingWidths = [
    "2 ft 6 in",
    "2 ft 8 in",
    "2 ft 10 in",
    "3 ft 0 in",
    "Other"
  ];

  String? openingHeight;

  List<String> openingHeights = [
    "6 ft 8 in",
    "7 ft 0 in",
    "Other",
  ];

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    // print("this is data:${widget.doorSwing}");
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
                  "Step 3 : Basic Measurements",
                  style: TextFontStyle.headline16w500cFFFFFFPoppins
                      .copyWith(color: AppColors.c1B243B),
                ),
                UIHelper.verticalSpace(24.h),
                Center(
                  child: Image.asset(
                    Assets.images.basicSize.path,
                    width: 230.w,
                  ),
                ),
                UIHelper.verticalSpace(33.h),
                Text(
                  "Opening Width Size (B)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                // CustomFormField(
                //   controller: _widthController,
                //   hintText: "Enter your Floor Number ",
                // ),
                CustomDropdown(
                  selectedValue: openingWidth,
                  hintText: 'Opening Width',
                  items: List.generate(
                    openingWidths.length,
                    (index) => openingWidths[index],
                  ),
                  onChanged: (value) {
                    setState(() {
                      openingWidth = value;
                    });
                  },
                  backgroundColor: Colors.transparent,
                  isBorder: true,
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Opening Height Size (C)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                // CustomFormField(
                //   controller: _heightController,
                //   hintText: "Enter your Floor Number ",
                // ),
                CustomDropdown(
                  selectedValue: openingHeight,
                  hintText: 'Opening Heights',
                  items: List.generate(
                    openingHeights.length,
                    (index) => openingHeights[index],
                  ),
                  onChanged: (value) {
                    setState(() {
                      openingHeight = value;
                    });
                  },
                  backgroundColor: Colors.transparent,
                  isBorder: true,
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Hinge Size (D)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  controller: _sizeController,
                  inputType: TextInputType.number,
                  hintText: "Hinge Size",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Hing Size Required";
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
                        FocusScope.of(context).unfocus();
                        if (openingWidth == null || openingWidth!.isEmpty) {
                          ToastUtil.showLongToast(
                              "Please select opening Width.");
                          return;
                        }

                        if (openingHeight == null || openingHeight!.isEmpty) {
                          ToastUtil.showLongToast(
                              "Please select opening Height.");
                          return;
                        }

                        if (_formKey.currentState!.validate()) {
                          NavigationService.navigateToWithArgs(Routes.step4, {
                            'doorName': widget.doorName,
                            'floorNumber': widget.floorNumber,
                            'buildingName': widget.buildingName,
                            'buildingLocation': widget.buildingLocation,
                            'notes': widget.notes,
                            'doorPic': widget.doorpic,
                            'floorPlan': widget.floorPlan,
                            'doorSwing': widget.doorSwing,
                            'openingWidth': openingWidth,
                            'openingHeight': openingHeight,
                            'hinge': _sizeController.text.trim(),
                          });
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
