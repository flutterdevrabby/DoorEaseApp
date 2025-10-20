import 'package:door_manage_app/helpers/loading_helper.dart';
import 'package:door_manage_app/helpers/toast.dart';
import 'package:flutter/gestures.dart';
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
import '../../../../helpers/ui_helpers.dart';
import '../../../../networks/api_access.dart';
import '../../../../provider/sign_up_provider.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _emailController = TextEditingController();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                    style: TextFontStyle.headline14w400c414042Poppins.copyWith(
                      color: AppColors.c797878,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                UIHelper.verticalSpace(30.h),

                // Name
                CustomTextField(
                  keyboardType: TextInputType.text,
                  controller: _nameController,
                  hintText: "Name",
                  validator: nameValidation,
                  prefixIcon: Assets.icons.name.path,
                ),
                UIHelper.verticalSpace(16.h),

                // Email
                CustomTextField(
                  keyboardType: TextInputType.emailAddress,
                  controller: _emailController,
                  hintText: "Email",
                  validator: emailValidation,
                  textInputAction: TextInputAction.next,
                  prefixIcon: Assets.icons.email.path,
                ),
                UIHelper.verticalSpace(16.h),

                // Password
                Consumer<SignupProvider>(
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
                      controller: _passwordController,
                      hintText: "Password",
                      validator: passwordValidation,
                    );
                  },
                ),
                UIHelper.verticalSpace(16.h),

                // Confirm Password
                Consumer<SignupProvider>(
                  builder: (context, provider, child) {
                    return CustomTextField(
                      obscureText: !provider.confirmPasswordVisible,
                      controller: _confirmController,
                      hintText: "Confirm Password",
                      validator: (value) => confirmPasswordValidation(
                        value,
                        _passwordController.text,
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
                      signupRx
                          .signUpRx(
                            name: _nameController.text.trim().toString(),
                            email: _emailController.text.trim().toString(),
                            password: _passwordController.text
                                .trim()
                                .toString(),
                          )
                          .waitingForSucess()
                          .then((success) {
                            if (success) {
                              ToastUtil.showLongToast(
                                "OTP sent to email, please verify to complete registration",
                              );
                              NavigationService.navigateToWithArgs(
                                Routes.otpverifyScreen,
                                {
                                  "email": _emailController.text
                                      .trim()
                                      .toString(),
                                },
                              );
                            }
                          });
                    }
                  },
                  //    onTap: _signUp,
                  btnName: "Create Account",
                  textStaus: false,
                ),
                UIHelper.verticalSpace(70.h),
                RichText(
                  text: TextSpan(
                    text: "Already a member?",
                    style: TextFontStyle.headline14w400c414042Poppins.copyWith(
                      color: AppColors.c141414,
                    ),
                    children: [
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            NavigationService.navigateTo(Routes.signUpScreen);
                          },

                        text: " Login",
                        style: TextFontStyle.headline14w700c61BBFFPoppins
                            .copyWith(color: AppColors.c61BBFF),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
