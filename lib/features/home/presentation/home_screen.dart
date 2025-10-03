import 'package:door_manage_app/helpers/loading_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../common_widget/custom_measurment_widget.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_access.dart';
import '../model/measurement_response.dart';
import 'widget/home_app_bar_widget.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, String>> measurements = [
    {
      "title": "Front Door 1, Floor: 6, 1115 Castleton",
      "subtitle": "36' × 80' , 2:30 PM, 12 Aug 2025"
    },
    {
      "title": "Back Door, Floor: 2, 221 Baker Street",
      "subtitle": "38' × 82' , 11:00 AM, 5 Sep 2025"
    },
    {
      "title": "Garage Door, Floor: Ground, 789 Elm Street",
      "subtitle": "42' × 84' , 4:45 PM, 20 Oct 2025"
    },
    {
      "title": "Back Door, Floor: 2, 221 Baker Street",
      "subtitle": "38' × 82' , 11:00 AM, 5 Sep 2025"
    },
    {
      "title": "Garage Door, Floor: Ground, 789 Elm Street",
      "subtitle": "42' × 84' , 4:45 PM, 20 Oct 2025"
    },
    {
      "title": "Back Door, Floor: 2, 221 Baker Street",
      "subtitle": "38' × 82' , 11:00 AM, 5 Sep 2025"
    },
    {
      "title": "Garage Door, Floor: Ground, 789 Elm Street",
      "subtitle": "42' × 84' , 4:45 PM, 20 Oct 2025"
    },
    {
      "title": "Back Door, Floor: 2, 221 Baker Street",
      "subtitle": "38' × 82' , 11:00 AM, 5 Sep 2025"
    },
    {
      "title": "Garage Door, Floor: Ground, 789 Elm Street",
      "subtitle": "42' × 84' , 4:45 PM, 20 Oct 2025"
    },
  ];

  Future<void> onRefresh() async {
    await getRecentMeasureRx.getRecentMeasure();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 55.h),
        child: HomeAppBarWidget(),
      ),
      body: RefreshIndicator(
        onRefresh: onRefresh,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  NavigationService.navigateTo(Routes.newMeasurmentScreen);
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 40.h),
                  decoration: BoxDecoration(
                      color: AppColors.allPrimaryColor,
                      borderRadius: BorderRadius.circular(6.r)),
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        Assets.icons.addMeasureIcon,
                        width: 24.w,
                      ),
                      UIHelper.verticalSpace(12.h),
                      Text(
                        "New Measurement",
                        style: TextFontStyle.headline18w600CFFFFFFPoppins,
                      ),
                      Text(
                        "Start measuring a new door",
                        style: TextFontStyle.headline12w400cA5A5A5Poppins
                            .copyWith(color: AppColors.cE4E4E4),
                      )
                    ],
                  ),
                ),
              ),
              UIHelper.verticalSpace(20.h),
              Text(
                "Recent Measure",
                style: TextFontStyle.headline16w500cFFFFFFPoppins
                    .copyWith(color: AppColors.c343434),
              ),
              UIHelper.verticalSpace(12.h),
              StreamBuilder(
                stream: getRecentMeasureRx.getRecentStreamStream,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasData) {
                    MeasurementResponse response = snapshot.data;

                    return RefreshIndicator(
                      onRefresh: onRefresh,
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: response.data?.length,
                        itemBuilder: (context, index) {
                          final data = response.data?[index];
                          return Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: CustomMeasurementWidget(
                              onTap: () {
                                getMeasurementDetailsRx
                                    .getMeasurementDetails(id: data!.id!)
                                    .waitingForSucess()
                                    .then((success) {
                                  if (success) {
                                    NavigationService.navigateToWithArgs(
                                      Routes.measurmentDetailsScreen,
                                      {
                                        'id': data.id,
                                      },
                                    );
                                  }
                                });
                              },
                              titile: data?.doorName ?? "",
                              subtitile:
                                  "${data?.heightC ?? ""} x ${data?.widthB ?? ""}",
                            ),
                          );
                        },
                      ),
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
