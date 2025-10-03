import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common_widget/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_access.dart';
import '../../profile/presentation/widget/profile_info_widget.dart';
import '../model/settings_response.dart';
import 'widget/custom_default_settings_widget.dart';
import 'widget/custom_measure_widget.dart';
import 'widget/custom_toggle_row.dart';


class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool? pushNotification;
  bool? emailNotification;
  bool hasInitialized = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 55.h),
        child: const CustomAppbar(
          showleading: false,
          apptitle: 'Settings',
          showaction: true,
        ),
      ),
      body: StreamBuilder(
        stream: getSettingsRx.getSettingsStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData) {
            SettingsResponse response = snapshot.data;

            final data = response.data;

            if (!hasInitialized && data != null) {
              pushNotification = data.notification == 1;
              emailNotification = data.email == 1;
              hasInitialized = true;
            }

            log("Push notification $pushNotification");
            log("Email notification $pushNotification");

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIHelper.verticalSpace(20.h),
                  Text(
                    "App Settings",
                    style: TextFontStyle.headline12w400cA5A5A5Poppins
                        .copyWith(color: AppColors.c6B7280),
                  ),
                  UIHelper.verticalSpace(16.h),
                  CustomMeasureWidget(data: data!),
                  UIHelper.verticalSpace(12.h),
                  Divider(
                    thickness: 1,
                    color: AppColors.cE3E3E3,
                  ),
                  UIHelper.verticalSpace(12.h),
                  CustomDefaultSettingsWidget(
                    titile: 'Default Door Type',
                    icon: Assets.icons.door,
                    subtitile: data.doorType ?? "",
                  ),
                  UIHelper.verticalSpace(32.h),
                  Text(
                    "Notifications",
                    style: TextFontStyle.headline12w400cA5A5A5Poppins
                        .copyWith(color: AppColors.c6B7280),
                  ),
                  UIHelper.verticalSpace(16.h),
                  CustomToggleRow(
                    iconPath: Assets.icons.pushNotificationIcon,
                    title: 'Push Notifications',
                    value: pushNotification ?? false,
                    onChanged: (bool value) {
                      setState(() {
                        pushNotification = value;
                        log("Value is ${pushNotification == true ? "1" : "0"}");

                        // Optional: make API call to update setting
                        // ApiAccess.updateNotification(value ? 1 : 0);
                      });
                    },
                  ),
                  UIHelper.verticalSpace(12.h),
                  Divider(
                    thickness: 1,
                    color: AppColors.cE3E3E3,
                  ),
                  UIHelper.verticalSpace(12.h),
                  CustomToggleRow(
                    iconPath: Assets.icons.emailIcon,
                    title: 'Email Notifications',
                    value: emailNotification ?? false,
                    onChanged: (bool value) {
                      setState(() {
                        emailNotification = value;
                      });
                    },
                  ),
                  UIHelper.verticalSpace(32.h),
                  Text(
                    "About",
                    style: TextFontStyle.headline12w500c02537BPoppins.copyWith(
                      color: AppColors.c4F4F4F,
                    ),
                  ),
                  UIHelper.verticalSpace(16.h),
                  CustomDefaultSettingsWidget(
                    titile: 'App Version',
                    icon: Assets.icons.info,
                    subtitile: '1.0.2',
                  ),
                  UIHelper.verticalSpace(12.h),
                  Divider(
                    thickness: 1,
                    color: AppColors.cE3E3E3,
                  ),
                  UIHelper.verticalSpace(12.h),
                  ProfileInfoWidget(
                      icon: Assets.icons.termsIcon,
                      titile: "Terms of Service",
                      onTap: () {
                        NavigationService.navigateTo(Routes.termsAndCodition);
                      }),
                  UIHelper.verticalSpace(12.h),
                  Divider(
                    thickness: 1,
                    color: AppColors.cE3E3E3,
                  ),
                  UIHelper.verticalSpace(12.h),
                  ProfileInfoWidget(
                      icon: Assets.icons.privacyIcon,
                      titile: "Privacy Policy",
                      onTap: () {
                        NavigationService.navigateTo(
                            Routes.privacyPolicyScreen);
                      }),
                  UIHelper.verticalSpace(12.h),
                  Divider(
                    thickness: 1,
                    color: AppColors.cE3E3E3,
                  ),
                  UIHelper.verticalSpace(12.h),
                  ProfileInfoWidget(
                    icon: Assets.icons.contactsIcon,
                    titile: "Contact Us",
                    onTap: () {
                      NavigationService.navigateTo(Routes.contactUsScreen);
                    },
                  ),
                  UIHelper.verticalSpace(10.h)
                ],
              ),
            );
          } else {
            return SizedBox.shrink();
          }
        },
      ),
    );
  }
}
