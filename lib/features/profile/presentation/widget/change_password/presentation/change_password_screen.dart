import 'package:door_manage_app/helpers/loading_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../common_widget/custom_appbar.dart';
import '../../../../../../common_widget/custom_button.dart';
import '../../../../../../common_widget/custom_form_field.dart';
import '../../../../../../constants/text_font_style.dart';
import '../../../../../../gen/colors.gen.dart';
import '../../../../../../helpers/navigation_service.dart' show NavigationService;
import '../../../../../../helpers/ui_helpers.dart';
import '../../../../../../networks/api_access.dart';


class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _currentPassController = TextEditingController();
  final _newPassController = TextEditingController();
  final _confirmPassController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    _currentPassController.dispose();
    _newPassController.dispose();
    _confirmPassController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 55.h),
        child: const CustomAppbar(
          apptitle: 'Profile',
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(40.h),
              Text(
                "Current Password",
                style: TextFontStyle.headline14w400c414042Poppins
                    .copyWith(color: AppColors.c12151A),
              ),
              UIHelper.verticalSpace(8.h),
              CustomFormField(
                controller: _currentPassController,
                inputType: TextInputType.number,
                textInputAction: TextInputAction.next,
                hintText: "--",
                isPass: true,
                isObsecure: true,
                validator: (value) {
                  if (value == "" || value!.isEmpty) {
                    return "Write your old password.";
                  }
                  if (value.length < 8) {
                    return "Minimum password length is 8.";
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(12.h),
              Text(
                "New Password",
                style: TextFontStyle.headline14w400c414042Poppins
                    .copyWith(color: AppColors.c12151A),
              ),
              UIHelper.verticalSpace(8.h),
              CustomFormField(
                controller: _newPassController,
                inputType: TextInputType.number,
                textInputAction: TextInputAction.next,
                hintText: "--",
                isPass: true,
                isObsecure: true,
                validator: (value) {
                  if (value == "" || value!.isEmpty) {
                    return "Write your New password.";
                  }
                  if (value.length < 8) {
                    return "Minimum password length is 8.";
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(12.h),
              Text(
                "Confirm Password",
                style: TextFontStyle.headline14w400c414042Poppins
                    .copyWith(color: AppColors.c12151A),
              ),
              UIHelper.verticalSpace(8.h),
              CustomFormField(
                controller: _confirmPassController,
                inputType: TextInputType.number,
                textInputAction: TextInputAction.done,
                hintText: "--",
                isPass: true,
                isObsecure: true,
                validator: (value) {
                  if (value == "" || value!.isEmpty) {
                    return "Write your Confirm password.";
                  }
                  if (value != _newPassController.text) {
                    return "Password and confirm password should be same.";
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(40.h),
              CustomButton(
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    changePasswordRx
                        .changePassword(
                          currentPassword: _currentPassController.text.trim(),
                          password: _newPassController.text.trim(),
                          confPass: _confirmPassController.text.trim(),
                        )
                        .waitingForSucess()
                        .then((success) {
                      if (success) {
                        NavigationService.goBack;
                      }
                    });
                  }
                },
                btnName: "Change Password",
                textStaus: false,
                borderRadius: 8.r,
              )
            ],
          ),
        ),
      ),
    );
  }
}
