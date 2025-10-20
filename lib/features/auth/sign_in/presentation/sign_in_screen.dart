import 'package:door_manage_app/common_widget/custom_field.dart';
import 'package:door_manage_app/gen/colors.gen.dart';
import 'package:door_manage_app/helpers/loading_helper.dart';
import 'package:door_manage_app/networks/api_access.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../../common_widget/custom_button.dart';
import '../../../../common_widget/custom_form_field.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../constants/validation.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/toast.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../../provider/sign_in_provider.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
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
                    style: TextFontStyle.headline14w400c414042Poppins.copyWith(
                      color: AppColors.c797878,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                UIHelper.verticalSpace(30.h),
                // Email Field
                CustomFormField(
                  controller: _emailController,
                  hintText: "Email",
                  validator: emailValidation,
                  textInputAction: TextInputAction.next,
                  //  prefixIcon: Assets.icons.email.path,
                ),
                UIHelper.verticalSpace(16.h),
                // Password Filed
                Consumer<SignInProvider>(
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
                          colorFilter: ColorFilter.mode(
                            Colors.black45,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      textInputAction: TextInputAction.done,
                      controller: _passwordController,
                      hintText: "Password",
                      validator: passwordValidation,
                    );
                  },
                ),
                UIHelper.verticalSpace(30.h),
                CustomButton(
                  onTap: () async {
                    if (_formKey.currentState!.validate()) {
                      signInRx
                          .signInRx(
                            email: _emailController.text.trim().toString(),

                            password: _passwordController.text
                                .trim()
                                .toString(),
                          )
                          .waitingForSucess()
                          .then((success) {
                            if (success) {
                              // NavigationService.navigateToReplacement(
                              //   Routes.navigationBarScreen,
                              // );

                              ToastUtil.showShortToast("Success");
                            }
                          });
                    }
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
                                Routes.forgetPassword,
                              );
                            },
                          text: "Reset It",
                          style: TextFontStyle.headline14w400c414042Poppins
                              .copyWith(
                                color: AppColors.cFF9600,
                                decoration: TextDecoration.underline,
                              ),
                        ),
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
                              NavigationService.navigateTo(Routes.signUpScreen);
                            },
                          text: "Create Account",
                          style: TextFontStyle.headline14w500c61BBFFPoppins
                              .copyWith(
                                color: AppColors.c61BBFF,
                                decoration: TextDecoration.underline,
                              ),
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
      ),
    );
  }
}
