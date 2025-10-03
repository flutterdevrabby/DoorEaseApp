import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common_widget/custom_alart_dialog_widget.dart';
import '../../../common_widget/custom_network_image.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_access.dart';
import 'widget/profile_info_widget.dart';


class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  
  @override
  void initState() {
    super.initState();
    userProfileRxObj.getProfile();
  }

  Future<void> onRefresh() async {
    await userProfileRxObj.getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        automaticallyImplyLeading: false,
        title: Text(
          "Profile",
          style: TextFontStyle.headline18w500c1B1F3BPoppins,
        ),
        elevation: 5,
        shadowColor: Colors.black12,
      ),
      // appBar: PreferredSize(
      //   preferredSize: Size(double.infinity, 55.h),
      //   child: const CustomAppbar(
      //     showleading: false,
      //     apptitle: 'Profile',
      //     showaction: true,
      //   ),
      // ),
      body: StreamBuilder(
          stream: userProfileRxObj.getProfileStream,
          builder: (context, snapShot) {
            if (snapShot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            if (snapShot.hasData) {
              var user = snapShot.data?.data;
              return RefreshIndicator(
                onRefresh: onRefresh,
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  children: [
                    UIHelper.verticalSpace(40.h),
                    Container(
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: AppColors.allPrimaryColor, width: 2.w),
                          shape: BoxShape.circle),
                      child: Center(
                        child: ClipOval(
                          child: CustomNetworkImageWidget(
                              width: 110.h,
                              height: 110.h,
                              urls:
                                  "https://t4.ftcdn.net/jpg/03/26/98/51/360_F_326985142_1aaKcEjMQW6ULp6oI9MYuv8lN9f8sFmj.jpg"),
                        ),
                      ),
                    ),
                    UIHelper.verticalSpace(16.h),
                    Text(
                      user!.name ?? "",
                      style: TextFontStyle.headline14w600c141414Poppins
                          .copyWith(color: AppColors.c12151A),
                    ),
                    UIHelper.verticalSpace(24.h),
                    ProfileInfoWidget(
                      icon: Assets.icons.profileInfo,
                      titile: 'View Profile',
                      onTap: () {
                        NavigationService.navigateTo(Routes.editProfileScreen);
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    Divider(
                      color: AppColors.cE3E3E3,
                      thickness: 1,
                    ),
                    UIHelper.verticalSpace(12.h),
                    ProfileInfoWidget(
                      icon: Assets.icons.lock,
                      titile: 'Change Password',
                      onTap: () {
                        NavigationService.navigateTo(
                            Routes.changePasswordScreen);
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    Divider(
                      color: AppColors.cE3E3E3,
                      thickness: 1,
                    ),
                    UIHelper.verticalSpace(12.h),
                    ProfileInfoWidget(
                      icon: Assets.icons.logout,
                      titile: 'Logout',
                      onTap: () {
                       
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    Divider(
                      color: AppColors.cE3E3E3,
                      thickness: 1,
                    ),
                    UIHelper.verticalSpace(12.h),
                    ProfileInfoWidget(
                      icon: Assets.icons.deleteIcon2,
                      titile: 'Delete',
                      onTap: () {
                        _showalartdialog();
                      },
                    ),
                  ],
                ),
              );
            } else {
              return SizedBox.shrink();
            }
          }),
    );
  }

  void _showalartdialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomAlartDialogWidget();
      },
    );
  }
}
