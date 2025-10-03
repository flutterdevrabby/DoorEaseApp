import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

import '../../../common_widget/custom_appbar.dart';
import '../../../common_widget/custom_button.dart';
import '../../../common_widget/custom_form_field.dart';
import '../../../common_widget/custom_network_image.dart';
import '../../../common_widget/image_picker.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_access.dart';


class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final ValueNotifier<XFile?> mainImage = ValueNotifier<XFile?>(null);
  @override
  void initState() {
    userProfileRxObj.getProfile().then((response) {
      _nameController.text = response.data?.name.toString() ?? "";
      _emailController.text = response.data?.email.toString() ?? "";
      _addressController.text = response.data?.address ?? "";
    });

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _addressController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 55.h),
        child: const CustomAppbar(
          apptitle: 'Profile',
          showaction: true,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: StreamBuilder(
            stream: userProfileRxObj.getProfileStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                Center(
                  child: CircularProgressIndicator(),
                );
              } else if (snapshot.hasData) {
                var model = snapshot.data?.data;
                var name = model?.name;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIHelper.verticalSpace(40.h),
                    ValueListenableBuilder<XFile?>(
                      valueListenable: mainImage,
                      builder: (context, value, child) {
                        return Stack(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColors.allPrimaryColor,
                                  width: 2.w,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: ClipOval(
                                  child: value == null
                                      ? CustomNetworkImageWidget(
                                          width: 110.h,
                                          height: 110.h,
                                          urls:
                                              "https://t4.ftcdn.net/jpg/03/26/98/51/360_F_326985142_1aaKcEjMQW6ULp6oI9MYuv8lN9f8sFmj.jpg",
                                        )
                                      : Image.file(
                                          File(value.path),
                                          width: 110.h,
                                          height: 110.h,
                                          fit: BoxFit.cover,
                                        ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 85.h,
                              left: 190.w,
                              child: GestureDetector(
                                onTap: () {
                                  showPickImageBottomSheet(context, mainImage);
                                },
                                child: Container(
                                  padding: EdgeInsets.all(5.56.sp),
                                  decoration: BoxDecoration(
                                    color: AppColors.cFFFFFF,
                                    borderRadius: BorderRadius.circular(5.56.r),
                                    border:
                                        Border.all(color: AppColors.c9ADBF6),
                                  ),
                                  child:
                                      SvgPicture.asset(Assets.icons.editIcon),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    Center(
                      child: Text(
                        name ?? "",
                        style: TextFontStyle.headline14w600c141414Poppins
                            .copyWith(color: AppColors.c12151A),
                      ),
                    ),
                    UIHelper.verticalSpace(24.h),
                    Text(
                      "Full Name",
                      style: TextFontStyle.headline14w400c414042Poppins
                          .copyWith(color: AppColors.c12151A),
                    ),
                    UIHelper.verticalSpace(8.h),
                    CustomFormField(
                      controller: _nameController,
                      hintText: "Full Name",
                    ),
                    UIHelper.verticalSpace(12.h),
                    Text(
                      "Email",
                      style: TextFontStyle.headline14w400c414042Poppins
                          .copyWith(color: AppColors.c12151A),
                    ),
                    UIHelper.verticalSpace(8.h),
                    CustomFormField(
                      controller: _emailController,
                      hintText: "email@gmail.com",
                    ),
                    UIHelper.verticalSpace(12.h),
                    Text(
                      "Address",
                      style: TextFontStyle.headline14w400c414042Poppins
                          .copyWith(color: AppColors.c12151A),
                    ),
                    UIHelper.verticalSpace(8.h),
                    CustomFormField(
                      controller: _addressController,
                      hintText: "--",
                    ),
                    UIHelper.verticalSpace(12.h),
                    UIHelper.verticalSpace(120.h),
                    CustomButton(
                      onTap: () {
                        updateProfileRxObj.updateProfile(
                            name: _nameController.text,
                            email: _emailController.text);
                      },
                      btnName: "Updated",
                      textStaus: false,
                      borderRadius: 8.r,
                    ),
                    UIHelper.verticalSpace(20.h)
                  ],
                );
              }
              return SizedBox.shrink();
            }),
      ),
    );
  }
}
