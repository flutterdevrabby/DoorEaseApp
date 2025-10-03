import 'package:door_manage_app/gen/colors.gen.dart' show AppColors;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common_widget/custom_button.dart';
import '../../../../common_widget/custom_form_field.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCrontroller = TextEditingController();
  final _passwordCrontroller = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    _emailCrontroller.dispose();
    _passwordCrontroller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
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
                  "Login Account",
                  style: TextFontStyle.headline24w600c00121Aoppins,
                ),
                UIHelper.verticalSpace(10.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w),
                  child: Text(
                    "Access your measurements anytime, anywhere with ease",
                    style: TextFontStyle.headline14w400c414042Poppins
                        .copyWith(color: AppColors.c797878),
                    textAlign: TextAlign.center,
                  ),
                ),
                UIHelper.verticalSpace(30.h),
                CustomFormField(
                  controller: _emailCrontroller,
                  hintText: "Email",
                  inputType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Type your email";
                    } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                        .hasMatch(value)) {
                      return "Enter a valid email";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                CustomFormField(
                  controller: _passwordCrontroller,
                  hintText: "Password Here",
                  isObsecure: true,
                  isPass: true,
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Type your password";
                    } else if (value.length < 8) {
                      return "Minimum password length is 8";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(30.h),
                CustomButton(
                  onTap: () {
                    /* if (_formKey.currentState!.validate()) {
                      loginRx
                          .login(
                              email: _emailCrontroller.text.trim(),
                              password: _passwordCrontroller.text.trim())
                          .waitingForSucess()
                          .then((success) {
                        if (success) {
                          NavigationService.navigateTo(
                              Routes.navigationBarScreen);
                        }
                      });
                    } */
                  },
                  btnName: "Login",
                  textStaus: false,
                ),
                UIHelper.verticalSpace(20.h),
                Center(
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: "Forget your password? ",
                      style: TextFontStyle.headline14w400c414042Poppins
                          .copyWith(color: AppColors.c141414),
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              NavigationService.navigateTo(
                                  Routes.forgetPassword);
                            },
                          text: "Reset It",
                          style: TextFontStyle.headline14w400c414042Poppins
                              .copyWith(
                            color: AppColors.cFF9600,
                            decoration: TextDecoration.underline,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                UIHelper.verticalSpace(50.h),
                Center(
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: "Don’t have an account? ",
                      style: TextFontStyle.headline14w400c414042Poppins
                          .copyWith(color: AppColors.c141414),
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              NavigationService.navigateTo(
                                  Routes.createAccountScreen);
                            },
                          text: "Create Account",
                          style: TextFontStyle.headline14w500c61BBFFPoppins
                              .copyWith(
                                  color: AppColors.c61BBFF,
                                  decoration: TextDecoration.underline),
                        )
                      ],
                    ),
                  ),
                ),
                UIHelper.verticalSpace(20.h)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
