import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../common_widget/custom_button.dart';
import '../../../../common_widget/custom_form_field.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';



class ResetPasswordScreen extends StatefulWidget {
  final String email;
  final String token;
  const ResetPasswordScreen(
      {super.key, required this.email, required this.token});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.cFFFFFF,
        appBar: AppBar(
          centerTitle: false,
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          title: GestureDetector(
            onTap: () {
              NavigationService.goBack;
            },
            child: SvgPicture.asset(
              Assets.icons.arrowBackIcon,
              width: 24.w,
            ),
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                UIHelper.verticalSpace(28.h),
                Center(
                  child: Image.asset(
                    Assets.images.globalImg.path,
                    height: 140.h,
                  ),
                ),
                UIHelper.verticalSpace(24.h),
                Text(
                  "New Password",
                  style: TextFontStyle.headline24w600c00121Aoppins,
                ),
                UIHelper.verticalSpace(10.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Text(
                    "Create a strong password to secure your account and continue measuring with ease.",
                    style: TextFontStyle.headline14w400c414042Poppins
                        .copyWith(color: AppColors.c797878),
                    textAlign: TextAlign.center,
                  ),
                ),
                UIHelper.verticalSpace(30.h),
                CustomFormField(
                  controller: _newPasswordController,
                  inputType: TextInputType.number,
                  hintText: "New Password",
                  textInputAction: TextInputAction.next,
                  isPass: true,
                  isObsecure: true,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Type your password";
                    } else if (value.length < 8) {
                      return "Minimum password length is 8";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                CustomFormField(
                  controller: _confirmPasswordController,
                  inputType: TextInputType.number,
                  hintText: "Confirm Password",
                  textInputAction: TextInputAction.done,
                  isPass: true,
                  isObsecure: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Type your confirm password';
                    } else if (value != _newPasswordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(40.h),
                CustomButton(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                     /*  resetPasswordRx
                          .resetPassword(
                            email: widget.email,
                            token: widget.token,
                            password: _newPasswordController.text.trim(),
                            confPass: _confirmPasswordController.text.trim(),
                          )
                          .waitingForSucess()
                          .then((success) {
                        if (success) {
                          ToastUtil.showLongToast(
                            "Password reset successfully.",
                          );
                          NavigationService.navigateTo(Routes.loginScreen);
                        }
                      }); */
                    }
                  },
                  btnName: "Confirm",
                  textStaus: false,
                ),
                UIHelper.verticalSpace(20.h)
              ],
            ),
          ),
        ));
  }
}
