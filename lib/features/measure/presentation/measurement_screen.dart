import 'package:door_manage_app/common_widget/custom_appbar.dart';
import 'package:door_manage_app/helpers/loading_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common_widget/custom_measurment_widget.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_access.dart';
import '../../home/model/measurement_response.dart';


class MeasurementScreen extends StatefulWidget {
  const MeasurementScreen({super.key});

  @override
  State<MeasurementScreen> createState() => _MeasurementScreenState();
}

class _MeasurementScreenState extends State<MeasurementScreen> {
  Future<void> onRefresh() async {
    await getSavedMeasureRx.getSavedMeasure();
    await getSubmittedMeasureRx.getSubmittedMeasure();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 55.h),
        child: const CustomAppbar(
          showleading: false,
          apptitle: 'Measure',
          showaction: true,
        ),
      ),
      body: DefaultTabController(
        length: 2,
        child: Padding(
          padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 20.h),
          child: Column(
            children: [
              TabBar(
                labelStyle: TextFontStyle.headline14w400c414042Poppins
                    .copyWith(color: AppColors.allPrimaryColor),
                indicatorColor: AppColors.allPrimaryColor,
                unselectedLabelColor: AppColors.c1B1F3B,
                dividerHeight: 10.h,
                automaticIndicatorColorAdjustment: true,
                dividerColor: AppColors.cEAECEF,
                indicatorPadding: EdgeInsets.symmetric(horizontal: 40.w),
                indicator: UnderlineTabIndicator(
                  borderSide: BorderSide(
                    width: 3.w,
                    color: AppColors.allPrimaryColor,
                  ),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(
                      8.r,
                    ),
                  ),
                ),
                tabs: [
                  Tab(
                    text: "Saved",
                  ),
                  Tab(text: "Submitted"),
                ],
              ),
              Container(
                height: 2.h, // Change thickness of divider
                color: AppColors.cEAECEF, // Change divider color
              ),
              UIHelper.verticalSpace(20.h),
              Expanded(
                child: TabBarView(
                  children: [
                    //saved
                    StreamBuilder(
                      stream: getSavedMeasureRx.getSavedMeasureStream,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        } else if (snapshot.hasData) {
                          MeasurementResponse response = snapshot.data;
                          return RefreshIndicator(
                            onRefresh: onRefresh,
                            child: ListView.builder(
                              // shrinkWrap: true,
                              // physics: NeverScrollableScrollPhysics(),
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

                    //submited
                    StreamBuilder(
                      stream: getSubmittedMeasureRx.getSubmittedMeasureStream,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        } else if (snapshot.hasData) {
                          MeasurementResponse response = snapshot.data;
                          return RefreshIndicator(
                            onRefresh: onRefresh,
                            child: ListView.builder(
                              // shrinkWrap: true,
                              // physics: NeverScrollableScrollPhysics(),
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
              // Image.asset(
              //   Assets.images.emtyImg.path,
              //   width: 153.w,
              //   height: 153.h,
              // ),
              // Text(
              //   "Empty page!",
              //   style: TextFontStyle.headline14w600c141414Poppins
              //       .copyWith(color: AppColors.c667085),
              // )
            ],
          ),
        ),
      ),
    );
  }
}
