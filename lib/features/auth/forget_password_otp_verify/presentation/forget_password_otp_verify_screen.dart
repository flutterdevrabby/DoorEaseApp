import 'package:door_manage_app/helpers/all_routes.dart';
import 'package:door_manage_app/helpers/loading_helper.dart';
import 'package:door_manage_app/helpers/navigation_service.dart';
import 'package:door_manage_app/helpers/toast.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:pinput/pinput.dart';

import '../../../../common_widget/custom_button.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../../networks/api_access.dart';

class ForgetPasswordOtpVerifyScreen extends StatefulWidget {
  final String email;
  const ForgetPasswordOtpVerifyScreen({super.key, required this.email});

  @override
  State<ForgetPasswordOtpVerifyScreen> createState() =>
      _ForgetPasswordOtpVerifyScreenState();
}

class _ForgetPasswordOtpVerifyScreenState
    extends State<ForgetPasswordOtpVerifyScreen> {
  final _otpController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              UIHelper.verticalSpace(28.h),
              Align(alignment: Alignment.topLeft, child: BackButton()),
              Center(
                child: Image.asset(Assets.images.globalImg.path, height: 140.h),
              ),
              UIHelper.verticalSpace(24.h),
              Text(
                "OTP Verification",
                style: TextFontStyle.headline24w600c00121Aoppins,
              ),
              UIHelper.verticalSpace(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Text(
                  "To ensure the safety and reliability of our community, please enter the 4-digit OTP sent to ${widget.email}.",
                  style: TextFontStyle.headline14w400c414042Poppins.copyWith(
                    color: AppColors.c797878,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              UIHelper.verticalSpace(30.h),
              Pinput(
                controller: _otpController,
                // You can pass your own SmsRetriever implementation based on any package
                // in this example we are using the SmartAuth
                //  smsRetriever: smsRetriever,
                // controller: pinController,
                //  focusNode: focusNode,
                // defaultPinTheme: defaultPinTheme,
                separatorBuilder: (index) => SizedBox(width: 10.w),
                // validator: (value) {
                //   return value == '2222' ? null : 'Pin is incorrect';
                // },
                mainAxisAlignment: MainAxisAlignment.center,
                hapticFeedbackType: HapticFeedbackType.lightImpact,
                onCompleted: (pin) {
                  debugPrint('onCompleted: $pin');
                },
                onChanged: (value) {
                  debugPrint('onChanged: $value');
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter your 4 digit otp code";
                  }
                  return null;
                },
                cursor: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(bottom: 9),
                      width: 30,
                      height: 1,
                      color: Colors.transparent,
                    ),
                  ],
                ),
                defaultPinTheme: PinTheme(
                  width: 62.w,
                  height: 59.h,
                  textStyle: TextStyle(fontSize: 24, color: AppColors.c00121A),
                  decoration: BoxDecoration(
                    color: AppColors.cFFFFFF,
                    borderRadius: BorderRadius.circular(15.r),
                    border: Border.all(color: AppColors.cDDDDDD, width: 2),
                  ),
                ),
                focusedPinTheme: PinTheme(
                  width: 62.w,
                  height: 59.h,
                  textStyle: TextStyle(fontSize: 24, color: AppColors.c00121A),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(15.r),
                    border: Border.all(color: AppColors.c02537B, width: 2),
                  ),
                ),
                submittedPinTheme: PinTheme(
                  width: 62.w,
                  height: 59.h,
                  textStyle: TextStyle(fontSize: 24, color: AppColors.c00121A),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(15.r),
                    border: Border.all(color: AppColors.c02537B, width: 2),
                  ),
                ),
                errorPinTheme: PinTheme(
                  width: 62.w,
                  height: 59.h,
                  textStyle: TextStyle(fontSize: 24, color: Colors.red),
                  decoration: BoxDecoration(
                    color: Colors.red[100],
                    borderRadius: BorderRadius.circular(15.r),
                    border: Border.all(color: Colors.red, width: 2),
                  ),
                ),
              ),
              UIHelper.verticalSpace(40.h),
              CustomButton(
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    forgetOtpRx
                        .forgetOtpRx(
                          email: widget.email,
                          otp: _otpController.text.trim().toString(),
                        )
                        .waitingForSucess()
                        .then((success) {
                          if (success) {
                            ToastUtil.showLongToast(
                              "OTP Verified Successfully",
                            );
                            NavigationService.navigateToWithArgs(
                              Routes.resetPasswordScreen,
                              {"email": widget.email},
                            );
                          }
                        });
                  }
                },
                btnName: "Verify",
                textStaus: false,
              ),
              UIHelper.verticalSpace(173.h),
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: "Don’t have a code?",
                    style: TextFontStyle.headline14w600c141414Poppins.copyWith(
                      color: AppColors.c141414,
                    ),
                    children: [
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            signUpResendOtpVerifiedRx
                                .signUpResendOtpVerifiedRx(
                                  email: widget.email,
                                  otp: _otpController.text.trim().toString(),
                                )
                                .waitingForSucess()
                                .then((success) {
                                  if (success) {
                                    ToastUtil.showLongToast(
                                      "A new OTP has been sent to your email.",
                                    );
                                  }
                                });
                          },
                        text: " Resend Code",
                        style: TextFontStyle.headline14w600c141414Poppins
                            .copyWith(color: AppColors.c02A5E8),
                      ),
                    ],
                  ),
                ),
              ),
              UIHelper.verticalSpace(20.h),
            ],
          ),
        ),
      ),
    );
  }
}
