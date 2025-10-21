import 'package:door_manage_app/helpers/all_routes.dart';
import 'package:door_manage_app/helpers/loading_helper.dart';
import 'package:door_manage_app/helpers/navigation_service.dart';
import 'package:door_manage_app/helpers/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:timer_button/timer_button.dart';

import '../../../../common_widget/custom_button.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../../networks/api_access.dart';
import '../../../../provider/otp_provider.dart';
import '../../widget/pinput_theme.dart';

class OtpVerifyScreen extends StatefulWidget {
  final String email;
  const OtpVerifyScreen({super.key, required this.email});

  @override
  State<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends State<OtpVerifyScreen> {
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
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child:
           Column(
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

              /// Pinput Form Field
              Consumer<OtpProvider>(
                builder: (context, provider, child) {
                  return Align(
                    alignment: Alignment.center,
                    child: Form(
                      key: _formKey,
                      child: Pinput(
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(4),
                        ],
                        forceErrorState: provider.isOtpInvalid,
                        isCursorAnimationEnabled: true,
                        keyboardType: TextInputType.number,
                        pinAnimationType: PinAnimationType.slide,
                        cursor: Container(
                          width: 2.w,
                          height: 20.h,
                          color: Colors.red,
                        ),
                        animationCurve: Curves.fastEaseInToSlowEaseOut,
                        textInputAction: TextInputAction.done,
                        length: 4,
                        defaultPinTheme: PinputThemeWidget.defaultTheme(
                          context,
                        ),
                        focusedPinTheme: PinputThemeWidget.focusedTheme(
                          context,
                        ),
                        submittedPinTheme: provider.isOtpInvalid
                            ? PinputThemeWidget.errorTheme(context)
                            : PinputThemeWidget.submittedTheme(context),
                        errorPinTheme: PinputThemeWidget.errorTheme(context),
                        pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                        showCursor: true,
                        onChanged: (pin) {
                          provider.validateOtp(pin);
                        },
                        onCompleted: (pin) {
                          provider.updateOtp(pin);
                        },
                        validator: (pin) {
                          if (pin == null || pin.isEmpty) {
                            provider.setOtpInvalid(true);
                            return 'Please enter the OTP';
                          } else if (pin.length != 4) {
                            provider.setOtpInvalid(true);
                            return 'The OTP must be 4 digits.';
                          }
                          provider.setOtpInvalid(false);
                          return null;
                        },
                      ),
                    ),
                  );
                },
              ),
              UIHelper.verticalSpace(40.h),
              CustomButton(
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    signUpOtpVerifiedRx
                        .signUpOtpVerifiedRx(
                          email: widget.email,
                          otp: _otpController.text.trim().toString(),
                        )
                        .waitingForSucess()
                        .then((success) {
                          if (success) {
                            NavigationService.navigateToReplacement(
                              Routes.congratulationsScreen,
                            );
                          }
                        });
                  }
                },
                btnName: "Verify",
                textStaus: false,
              ),
              UIHelper.verticalSpace(173.h),

              TimerButton.builder(
                builder: (context, timeLeft) {
                  return RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: timeLeft == 0 ? "Didn't receive a code? " : "",
                      style: TextFontStyle.headline14w600c141414Poppins
                          .copyWith(color: AppColors.c141414),
                      children: [
                        TextSpan(
                          text: timeLeft == 0
                              ? "Resend"
                              : "Send Code again in ${timeLeft}s",

                          style: TextFontStyle.headline14w600c141414Poppins
                              .copyWith(color: AppColors.c02A5E8),
                        ),
                      ],
                    ),
                  );
                },
                onPressed: () {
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
                timeOutInSeconds: 120,
              ),

              UIHelper.verticalSpace(20.h),
            ],
          ),
        
      ),
    );
  }
}
