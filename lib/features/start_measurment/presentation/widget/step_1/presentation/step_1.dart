import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

import 'package:permission_handler/permission_handler.dart';

import '../../../../../../common_widget/custom_appbar.dart';
import '../../../../../../common_widget/custom_form_field.dart';
import '../../../../../../common_widget/image_picker.dart';
import '../../../../../../constants/text_font_style.dart';
import '../../../../../../gen/assets.gen.dart';
import '../../../../../../gen/colors.gen.dart';
import '../../../../../../helpers/all_routes.dart';
import '../../../../../../helpers/navigation_service.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../helpers/ui_helpers.dart';
import '../../custom_file_uplo0ad_widget.dart';

class Step1 extends StatefulWidget {
  const Step1({super.key});

  @override
  State<Step1> createState() => _Step1State();
}

class _Step1State extends State<Step1> {
  final _doorNameController = TextEditingController();
  final _floorNumberController = TextEditingController();

  final _buildingNameController = TextEditingController();
  final _buildingLocationController = TextEditingController();
  final _additionalNotesController = TextEditingController();
  final ValueNotifier<XFile?> mainImage = ValueNotifier<XFile?>(null);
  XFile? pickedFile;
  String? _doorFileName;

  final _formKey = GlobalKey<FormState>();
  void pickFile() async {
    var status = await Permission.storage.status;
    debugPrint("storage permission $status");

    if (await Permission.storage.isDenied) {
      debugPrint("storage permission ===$status");
      await Permission.storage.request();
    } else {
      debugPrint("permission storage $status");
      // Proceed with file picker
    }

    log("Pick File");
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null && result.files.isNotEmpty) {
      final file = result.files.first;

      setState(() {
        _doorFileName = file.name;
        // Convert the picked file to XFile
        pickedFile = XFile(file.path!);
        log("Picked file path ${pickedFile!.path}");
      });
    } else {
      // Handle cancel or no file selected
    }
  }

  void removeFile() {
    setState(() {
      _doorFileName = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    // var provider = Provider.of<AuthProvider>(context);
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
                  "Step 1: Door & Building Information",
                  style: TextFontStyle.headline16w500cFFFFFFPoppins
                      .copyWith(color: AppColors.c1B243B),
                ),
                UIHelper.verticalSpace(20.h),
                Text(
                  "Door Name",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  controller: _doorNameController,
                  hintText: "Enter your door name",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Door Name Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Floor Number",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  controller: _floorNumberController,
                  hintText: "Enter your Floor Number",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Floor Number Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Building Name",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  controller: _buildingNameController,
                  hintText: "Enter your building name",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Building Name Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Building Location",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  controller: _buildingLocationController,
                  hintText: "Enter your building location",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Building Location Required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Additional Notes (Optional)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  textInputAction: TextInputAction.done,
                  maxline: 3,
                  controller: _additionalNotesController,
                  hintText: "Add any extra information..",
                  // validator: (value) {
                  //   if (value == null || value.isEmpty) {
                  //     return "Write additional notes.";
                  //   }
                  //   return null;
                  // },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Door Picture",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.r),
                Text(
                  'Upload images of the door or door opening to provide reference.',
                  style: TextFontStyle.headline12w400cA5A5A5Poppins
                      .copyWith(color: AppColors.c929292),
                ),
                UIHelper.verticalSpace(8.r),
                ValueListenableBuilder<XFile?>(
                  valueListenable: mainImage,
                  builder: (context, value, child) {
                    if (value == null) {
                      return CustomFileUploadWidget(
                        fileType: 'JPG, PNG • Max 5MB',
                        onTap: () {
                          showPickImageBottomSheet(context, mainImage);
                          // log("message");
                        },
                      );
                    } else {
                      return Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12.r),
                            child: Image.file(
                              File(value.path),
                              fit: BoxFit.cover,
                              width: double.maxFinite,
                              height: 140.h,
                            ),
                          ),
                          Positioned(
                            top: 4.h,
                            right: 4.w,
                            child: GestureDetector(
                              onTap: () {
                                mainImage.value = null;
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.black38,
                                  // boxShadow: [
                                  //   BoxShadow(
                                  //     color: Colors.black.withValues(alpha: 0.1),
                                  //     blurRadius: 3.r,
                                  //   )
                                  // ],
                                ),
                                padding: EdgeInsets.all(4.r),
                                child: Icon(
                                  Icons.close_rounded,
                                  color: AppColors.cFFFFFF,
                                  size: 20.sp,
                                ),
                                // child: SvgPicture.asset(
                                //   Assets.icons.removeIcon3,
                                //   width: 20.w,
                                //   colorFilter: ColorFilter.mode(
                                //       AppColors.cFFFFFF, BlendMode.dstOut),
                                //   // color: AppColors.cFFFFFF,
                                // ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
                UIHelper.verticalSpace(16.h),
                Text(
                  "Floorplan (Optional)",
                  style: TextFontStyle.headline14w500c61BBFFPoppins
                      .copyWith(color: AppColors.c12151A),
                ),
                UIHelper.verticalSpace(8.r),
                Text(
                  'Upload a floorplan or any relevant building layout document (optional).',
                  style: TextFontStyle.headline12w400cA5A5A5Poppins
                      .copyWith(color: AppColors.c929292),
                ),
                UIHelper.verticalSpace(8.r),
                _doorFileName == null
                    ? CustomFileUploadWidget(
                        fileType: 'PDF',
                        onTap: pickFile,
                      )
                    : Row(
                        children: [
                          SvgPicture.asset(
                            Assets.icons.pdf,
                            width: 22.w,
                          ),
                          UIHelper.horizontalSpace(6.w),
                          Expanded(
                            child: Text(
                              _doorFileName!,
                              style: TextFontStyle.headline14w400c414042Poppins
                                  .copyWith(color: AppColors.c222222),
                            ),
                          ),
                          GestureDetector(
                            onTap: removeFile,
                            child: SvgPicture.asset(
                              Assets.icons.removeIcon3,
                              width: 20.w,
                            ),
                          ),
                        ],
                      ),
                UIHelper.verticalSpace(43.h),
                Align(
                  alignment: Alignment.bottomRight,
                  child: GestureDetector(
                    onTap: () async {
                      FocusScope.of(context).unfocus();
                      if (_formKey.currentState!.validate()) {
                        if (mainImage.value == null) {
                          ToastUtil.showLongToast(
                              "Please upload a door picture.");
                          return;
                        }
                        NavigationService.navigateToWithArgs(
                          Routes.step2,
                          {
                            'doorName': _doorNameController.text.trim(),
                            'floorNumber': _floorNumberController.text.trim(),
                            'buildingName': _buildingNameController.text.trim(),
                            'buildingLocation':
                                _buildingLocationController.text.trim(),
                            'notes': _additionalNotesController.text,
                            "doorPic": mainImage.value,
                            "floorPlan": pickedFile,
                          },
                        );
                      } else {
                        ToastUtil.showLongToast(
                          "Please fillup all the information",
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
