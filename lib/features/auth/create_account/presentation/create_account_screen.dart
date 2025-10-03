import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common_widget/custom_button.dart';
import '../../../../common_widget/custom_form_field.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';


class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _emailController = TextEditingController();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   automaticallyImplyLeading: false,
      //   backgroundColor: Colors.white,
      //   title: GestureDetector(
      //     onTap: () {
      //       NavigationService.goBack;
      //     },
      //     child: SvgPicture.asset(
      //       Assets.icons.arrowBackIcon,
      //       width: 24.w,
      //     ),
      //   ),
      // ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                UIHelper.verticalSpace(18.h),
                Center(
                  child: Image.asset(
                    Assets.images.globalImg.path,
                    height: 140.h,
                  ),
                ),
                UIHelper.verticalSpace(24.h),
                Text(
                  "Create Account",
                  style: TextFontStyle.headline24w600c00121Aoppins,
                ),
                UIHelper.verticalSpace(10.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w),
                  child: Text(
                    "Create an account to easily store and manage your door measurements in one place.",
                    style: TextFontStyle.headline14w400c414042Poppins
                        .copyWith(color: AppColors.c797878),
                    textAlign: TextAlign.center,
                  ),
                ),
                UIHelper.verticalSpace(30.h),
                CustomFormField(
                  controller: _nameController,
                  hintText: "Full Name",
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Type your Name";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                CustomFormField(
                  controller: _emailController,
                  inputType: TextInputType.emailAddress,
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
                UIHelper.verticalSpace(16.h),
                CustomFormField(
                  controller: _passwordController,
                  hintText: "Password Here",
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
                  controller: _confirmController,
                  textInputAction: TextInputAction.done,
                  isPass: true,
                  isObsecure: true,
                  hintText: "Confirm Password Here",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Type your confirm password';
                    } else if (value != _passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(40.h),
                CustomButton(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                     /*  signupRXobj
                          .signup(
                            name: _nameController.text,
                            email: _emailController.text.trim(),
                            password: _passwordController.text.trim(),
                            confirmPass: _confirmController.text.trim(),
                          )
                          .waitingForSucess()
                          .then((success) {
                        if (success) {
                          NavigationService.navigateToWithArgs(
                            Routes.emailVerifyScreen,
                            {
                              "email": _emailController.text,
                            },
                          );
                        }
                      });*/
                    } 
                  },
                  btnName: "Create Account",
                  textStaus: false,
                ),
                UIHelper.verticalSpace(70.h),
                Center(
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: "Already a member?",
                      style: TextFontStyle.headline14w400c414042Poppins
                          .copyWith(color: AppColors.c141414),
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              NavigationService.navigateTo(Routes.loginScreen);
                            },
                          text: " Login",
                          style: TextFontStyle.headline14w700c61BBFFPoppins
                              .copyWith(
                            color: AppColors.c61BBFF,
                          ),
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
