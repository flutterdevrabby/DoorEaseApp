import 'package:door_manage_app/helpers/all_routes.dart';
import 'package:door_manage_app/helpers/loading_helper.dart';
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
import '../../../../networks/api_access.dart';


class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.cFFFFFF,
        appBar: AppBar(
          centerTitle: false,
          automaticallyImplyLeading: false,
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
                  "Forget Password",
                  style: TextFontStyle.headline24w600c00121Aoppins,
                ),
                UIHelper.verticalSpace(10.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Text(
                    "Enter your email to reset your password and regain access to your account.",
                    style: TextFontStyle.headline14w400c414042Poppins
                        .copyWith(color: AppColors.c797878),
                    textAlign: TextAlign.center,
                  ),
                ),
                UIHelper.verticalSpace(30.h),
                CustomFormField(
                  controller: _emailController,
                  textInputAction: TextInputAction.done,
                  hintText: "Email",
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
                UIHelper.verticalSpace(40.h),
                CustomButton(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      forgetPasswordRx
                          .forgetPasswordRx(email: _emailController.text.trim())
                          .waitingForSucess()
                          .then((success) {
                        if (success) {
                          NavigationService.navigateToWithArgs(
                            Routes.forgetPasswordOtpVerifyScreen,
                            {
                              "email": _emailController.text.trim().toString(),
                            },
                          );
                        }
                      }); 
                    }
                  },
                  btnName: "Continue",
                  textStaus: false,
                ),
                UIHelper.verticalSpace(20.h)
              ],
            ),
          ),
        ));
  }
}
