import 'package:door_manage_app/helpers/loading_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../common_widget/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_access.dart';
import '../model/notification_response.dart';


class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<Map<String, String>> notifications = [
    {
      "title": "Lorem ipsum",
      "subtitle": "Lorem ipsum dolor sit amet",
      "time": "11:28 AM",
    },
    {
      "title": "Notification Title 2",
      "subtitle": "Some notification description",
      "time": "10:15 AM",
    },
    {
      "title": "Notification Title 3",
      "subtitle": "Notification description here",
      "time": "09:05 AM",
    },
    {
      "title": "Notification Title 2",
      "subtitle": "Some notification description",
      "time": "10:15 AM",
    },
    {
      "title": "Notification Title 3",
      "subtitle": "Notification description here",
      "time": "09:05 AM",
    },
    {
      "title": "Notification Title 2",
      "subtitle": "Some notification description",
      "time": "10:15 AM",
    },
    {
      "title": "Notification Title 3",
      "subtitle": "Notification description here",
      "time": "09:05 AM",
    },
    {
      "title": "Notification Title 2",
      "subtitle": "Some notification description",
      "time": "10:15 AM",
    },
    {
      "title": "Notification Title 3",
      "subtitle": "Notification description here",
      "time": "09:05 AM",
    },
    {
      "title": "Notification Title 3",
      "subtitle": "Notification description here",
      "time": "09:05 AM",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 55.h),
        child: const CustomAppbar(
          apptitle: 'Notification',
          showaction: true,
        ),
      ),
      body: StreamBuilder(
        stream: getNotificationRx.getNotificationStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData) {
            NotificationResponse response = snapshot.data;
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Recent",
                            style: TextFontStyle.headline14w500c61BBFFPoppins
                                .copyWith(color: AppColors.c262626),
                          ),
                          UIHelper.horizontalSpace(9.w),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 6.w),
                            decoration: BoxDecoration(
                              color: AppColors.allPrimaryColor,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              "${response.data?.unreadNotification ?? ""}",
                              style: TextFontStyle.headline10w500cFFFFFFPoppins,
                            ),
                          ),
                        ],
                      ),
                      InkWell(
                        onTap: () {
                          clearNotificationRx
                              .clearNotification()
                              .waitingForSucess()
                              .then((success) async {
                            if (success) {
                              await getNotificationRx.getNotification();
                            }
                          });
                        },
                        child: Text(
                          "Clear All",
                          style: TextFontStyle.headline14w500c61BBFFPoppins
                              .copyWith(color: AppColors.cD90000),
                        ),
                      )
                    ],
                  ),
                  UIHelper.verticalSpace(22.h),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: response.data?.notifications?.length,
                    itemBuilder: (context, index) {
                      final data = response.data?.notifications?[index];
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(bottom: 20.h),
                            padding: EdgeInsets.all(6.sp),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.cDBDBDB),
                              borderRadius: BorderRadius.circular(5.69.r),
                            ),
                            child: SvgPicture.asset(
                              Assets.icons.notification,
                            ),
                          ),
                          UIHelper.horizontalSpace(13.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  spacing: 8.w,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        data?.title ?? "",
                                        style: TextFontStyle
                                            .headline13w500c393939Poppins,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Text(
                                      notifications[index]["time"]!,
                                      style: TextFontStyle
                                          .headline10w500cFFFFFFPoppins
                                          .copyWith(
                                        color: AppColors.c262626,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        data?.message ?? "",
                                        style: TextFontStyle
                                            .headline10w500cFFFFFFPoppins
                                            .copyWith(color: AppColors.c4A4A4A),
                                      ),
                                    ),
                                    if (data?.readAt == null)
                                      Container(
                                        height: 8.h,
                                        width: 8.w,
                                        decoration: BoxDecoration(
                                          color: AppColors.allPrimaryColor,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                  ],
                                ),
                                UIHelper.verticalSpace(6.h),
                                Container(
                                  color: AppColors.cDBDBDB,
                                  height: 1.h,
                                  width: double.maxFinite,
                                ),
                                // Divider(
                                //   indent: 45.w,
                                //   thickness: 1,
                                //   color: AppColors.cDBDBDB,
                                // ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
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
