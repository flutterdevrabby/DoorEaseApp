import 'package:door_manage_app/helpers/loading_helper.dart';
import 'package:door_manage_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../../common_widget/custom_button.dart';
import '../../../../common_widget/custom_field.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../constants/validation.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/toast.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../../provider/reset_password_provider.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String email;

  const ResetPasswordScreen({super.key, required this.email});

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
          child: SvgPicture.asset(Assets.icons.arrowBackIcon, width: 24.w),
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
                child: Image.asset(Assets.images.globalImg.path, height: 140.h),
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
                  style: TextFontStyle.headline14w400c414042Poppins.copyWith(
                    color: AppColors.c797878,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              UIHelper.verticalSpace(30.h),

              // Password
              Consumer<ResetPasswordProvider>(
                builder: (context, provider, child) {
                  return CustomTextField(
                    obscureText: !provider.passwordVisible,
                    keyboardType: TextInputType.visiblePassword,
                    prefixIcon: Assets.icons.lock2.path,
                    suffixIcon: IconButton(
                      onPressed: provider.togglePasswordVisibility,
                      icon: SvgPicture.asset(
                        provider.passwordVisible
                            ? Assets.icons.eyeOn
                            : Assets.icons.eyeOff,
                        width: 20.w,
                        height: 20.h,
                        fit: BoxFit.none,
                        colorFilter: const ColorFilter.mode(
                          Colors.black45,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    controller: _newPasswordController,
                    hintText: "Password",
                    validator: passwordValidation,
                  );
                },
              ),
              UIHelper.verticalSpace(16.h),

              // Confirm Password
              Consumer<ResetPasswordProvider>(
                builder: (context, provider, child) {
                  return CustomTextField(
                    obscureText: !provider.confirmPasswordVisible,
                    controller: _confirmPasswordController,
                    hintText: "Confirm Password",
                    validator: (value) => confirmPasswordValidation(
                      value,
                      _newPasswordController.text,
                    ),
                    prefixIcon: Assets.icons.lock2.path,
                    suffixIcon: IconButton(
                      onPressed: provider.toggleConfirmPasswordVisibility,
                      icon: SvgPicture.asset(
                        provider.confirmPasswordVisible
                            ? Assets.icons.eyeOn
                            : Assets.icons.eyeOff,
                        width: 20.w,
                        height: 20.h,
                        fit: BoxFit.none,
                        colorFilter: const ColorFilter.mode(
                          Colors.black45,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  );
                },
              ),

              UIHelper.verticalSpace(40.h),
              CustomButton(
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    resetPasswordRx
                        .resetPasswordRx(
                          email: widget.email,
                          newPassword: _confirmPasswordController.text
                              .trim()
                              .toString(),
                        )
                        .waitingForSucess()
                        .then((success) {
                          if (success) {
                            ToastUtil.showLongToast(
                              "Password reset successfully.",
                            );
                            NavigationService.navigateToReplacement(
                              Routes.signInScreen,
                            );
                          }
                        });
                  }
                },
                btnName: "Confirm",
                textStaus: false,
              ),
              UIHelper.verticalSpace(20.h),
            ],
          ),
        ),
      ),
    );
  }
}
