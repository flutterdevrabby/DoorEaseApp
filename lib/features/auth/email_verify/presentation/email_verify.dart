import 'package:door_manage_app/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';

class EmailVerifyScreen extends StatefulWidget {
  final String email;
  const EmailVerifyScreen({super.key, required this.email});

  @override
  State<EmailVerifyScreen> createState() => _EmailVerifyScreenState();
}

class _EmailVerifyScreenState extends State<EmailVerifyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: BackButton(
                  color: Colors.black,
                  onPressed: () => NavigationService.goBack,
                ),
              ),
              UIHelper.verticalSpace(28.h),
              Center(
                child: Image.asset(Assets.images.globalImg.path, height: 140.h),
              ),
              UIHelper.verticalSpace(24.h),
              Text(
                "Email Verification",
                style: TextFontStyle.headline24w600c00121Aoppins,
              ),
              UIHelper.verticalSpace(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Text(
                  "To ensure the safety and reliability of our community,A verification link has been sent to ${widget.email}. Please verify your email to continue.",
                  style: TextFontStyle.headline14w400c414042Poppins.copyWith(
                    color: AppColors.c797878,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              UIHelper.verticalSpace(40.h),
              CircularProgressIndicator(color: AppColors.c02A5E8),
              UIHelper.verticalSpace(20.h),
              Text(
                "Waiting for email verification...",
                style: TextFontStyle.headline14w400c414042Poppins,
              ),
              UIHelper.verticalSpace(30.h),
              GestureDetector(
                onTap: () {},
                child: Text(
                  "Resend Email",

                  style: TextFontStyle.headline14w600c141414Poppins.copyWith(
                    color: AppColors.c02A5E8,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
