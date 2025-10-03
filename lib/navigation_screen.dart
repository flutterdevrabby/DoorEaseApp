import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'constants/text_font_style.dart';
import 'features/home/presentation/home_screen.dart';
import 'features/measure/presentation/measurement_screen.dart';
import 'features/profile/presentation/profile_screen.dart';
import 'features/settings/presentation/settings_screen.dart';
import 'gen/assets.gen.dart';
import 'gen/colors.gen.dart';
import 'networks/api_access.dart';


class NavigationBarScreen extends StatefulWidget {
  const NavigationBarScreen({super.key});

  @override
  State<NavigationBarScreen> createState() => _NavigationBarScreenState();
}

class _NavigationBarScreenState extends State<NavigationBarScreen> {
  int selectedIndex = 0;
  final List<Widget> _screens = [
    HomeScreen(),
    MeasurementScreen(),
    SettingsScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    getRecentMeasureRx.getRecentMeasure();
    getSavedMeasureRx.getSavedMeasure();
    getSubmittedMeasureRx.getSubmittedMeasure();
    getNotificationRx.getNotification();
    getSettingsRx.getSettings();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[selectedIndex],
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: AppColors.cFFFFFF,
          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
            (states) {
              if (states.contains(WidgetState.selected)) {
                return TextFontStyle.headline12w500c02537BPoppins;
              }
              return TextFontStyle.headline12w500c02537BPoppins
                  .copyWith(color: AppColors.cA7A7A7);
            },
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.cFFFFFF,
            // borderRadius: BorderRadius.only(
            //   topLeft: Radius.circular(20.r),
            //   topRight: Radius.circular(20.r),
            // ),
            boxShadow: [
              BoxShadow(
                color: Color(0x33BEBEBE),
                blurRadius: 17,
                offset: Offset(0, -5),
                spreadRadius: 0,
              )
            ],
          ),
          child: NavigationBar(
            backgroundColor: Colors.transparent,
            indicatorColor: Colors.transparent,
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            destinations: [
              NavigationDestination(
                icon: SvgPicture.asset(
                  Assets.icons.homeFill,
                  width: 24.w,
                ),
                selectedIcon: SvgPicture.asset(
                  Assets.icons.homeBold,
                  width: 24.w,
                ),
                label: "Home",
              ),
              NavigationDestination(
                icon: SvgPicture.asset(
                  Assets.icons.measureFill,
                  width: 24.w,
                ),
                selectedIcon: SvgPicture.asset(
                  Assets.icons.measureBold,
                  width: 24.w,
                ),
                label: "Measure",
              ),
              // GestureDetector(
              //   onTap: () {
              //     NavigationService.navigateTo(Routes.uploadProductScreen);
              //   },
              //   child: Container(
              //     padding: EdgeInsets.all(9.sp),
              //     decoration: const BoxDecoration(
              //         color: AppColors.c003F5F, shape: BoxShape.circle),
              //     child: SvgPicture.asset(Assets.icons.addIcon),
              //   ),
              // ),
              NavigationDestination(
                icon: SvgPicture.asset(
                  Assets.icons.settingFill,
                  width: 24.w,
                ),
                selectedIcon: SvgPicture.asset(
                  Assets.icons.settingBold,
                  width: 24.w,
                ),
                label: "Setting",
              ),
              NavigationDestination(
                icon: SvgPicture.asset(
                  Assets.icons.profileFill,
                  width: 24.w,
                ),
                selectedIcon: SvgPicture.asset(
                  Assets.icons.profileBold,
                  width: 24.w,
                ),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
