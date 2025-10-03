import 'dart:developer';

import 'package:door_manage_app/helpers/loading_helper.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../common_widget/custom_button.dart';
import '../../../common_widget/custom_network_image.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_access.dart';
import '../../../provider/auth_provider.dart';
import '../model/measurement_details_response.dart';
import 'widget/custom_door_information_widget.dart';

class MeasurmentDetailsScreen extends StatefulWidget {
  final int id;
  const MeasurmentDetailsScreen({super.key, required this.id});

  @override
  State<MeasurmentDetailsScreen> createState() =>
      _MeasurmentDetailsScreenState();
}

class _MeasurmentDetailsScreenState extends State<MeasurmentDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    //var provider = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldColor,
        elevation: 5,
        shadowColor: Colors.black12,
        centerTitle: true,
        // shadowColor: AppColors.c000000,
        title: Text("Measurement Details"),
        actions: [
          StreamBuilder(
            stream: getMeasurementDetailsRx.getMeasurementDetailsStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (snapshot.hasData) {
                MeasurementDetailsResponse response = snapshot.data;
                return PopupMenuButton(
                  icon: Icon(Icons.more_vert),
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  onSelected: (value) async {
                    if (value == 'edit') {
                      // NavigationService.navigateToWithArgs(
                      //   Routes.updateProgramRoute,
                      //   {
                      //     'id': id,
                      //     'masjidId': masjidId,
                      //     // 'isVerified': isVerified
                      //   },
                      // );
                    } else if (value == "share") {
                      log("Click");
                      Share.share('Check out the app https://google.com',
                          subject: 'Your App Name');
                    } else if (value == "download") {
                      // Navigator.pop(context);
                      await NavigationService.navigateToWithArgs(
                        Routes.pdfScreen,
                        {
                          'data': response.data,
                        },
                      );
                    } else if (value == "floorPlan") {
                    } else if (value == "delete") {
                      deleteMeasurementRx
                          .deleteMeasurement(id: response.data!.id!)
                          .waitingForSucess()
                          .then((success) {
                        if (success) {
                          NavigationService.navigateToReplacementUntil(
                              Routes.navigationBarScreen);
                        }
                      });
                    }
                  },
                  itemBuilder: (context) {
                    return [
                      PopupMenuItem(
                        value: 'edit',
                        child: Text(
                          "Edit",
                          style: TextFontStyle.headline12w400cA5A5A5Poppins
                              .copyWith(color: AppColors.c353535),
                        ),
                      ),
                      PopupMenuItem(
                        value: 'share',
                        child: Text(
                          "Share",
                          style: TextFontStyle.headline12w400cA5A5A5Poppins
                              .copyWith(color: AppColors.c353535),
                        ),
                      ),
                      PopupMenuItem(
                        value: 'download',
                        child: GestureDetector(
                          onTap: () {
                            NavigationService.navigateToWithArgs(
                              Routes.pdfScreen,
                              {
                                'data': response.data,
                              },
                            );
                          },
                          child: Text(
                            'Download',
                            style: TextFontStyle.headline12w400cA5A5A5Poppins
                                .copyWith(color: AppColors.c353535),
                          ),
                        ),
                      ),
                      PopupMenuItem(
                        value: 'floorPlan',
                        child: Text(
                          "Floor Plan",
                          style: TextFontStyle.headline12w400cA5A5A5Poppins
                              .copyWith(color: AppColors.c353535),
                        ),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: Text(
                          "Delete",
                          style: TextFontStyle.headline12w400cA5A5A5Poppins
                              .copyWith(color: AppColors.c353535),
                        ),
                      ),
                    ];
                  },
                );
              } else {
                return SizedBox.shrink();
              }
            },
          ),
        ],
      ),

      // PreferredSize(
      //   preferredSize: Size(double.infinity, 55.h),
      //   child: CustomAppbar(
      //     apptitle: 'Measurement Details',
      //     showaction: false,
      //     pressActionIcon: () {
      //       },
      //   ),
      // ),
      body: StreamBuilder(
        stream: getMeasurementDetailsRx.getMeasurementDetailsStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData) {
            MeasurementDetailsResponse response = snapshot.data;

            final data = response.data;
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        Assets.icons.confr,
                        width: 12.w,
                      ),
                      UIHelper.horizontalSpace(4.w),
                      Expanded(
                        child: Text(
                          "Your door measurements have been successfully saved.",
                          style: TextFontStyle.headline10w400cFFFFFFPoppins
                              .copyWith(color: AppColors.c02BC7D),
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(10.h),
                  Text(
                    "Door Information",
                    style: TextFontStyle.headline15w500c353535poppins,
                  ),
                  UIHelper.verticalSpace(12.h),
                  CustomDoorInformationWidget(
                    doorName: data?.doorName ?? "N/A",
                    floorName: data?.floorNumber ?? "",
                    buildingName: data?.buildingName ?? "",
                    buildingLocation: data?.buildingLocation ?? "",
                  ),
                  UIHelper.verticalSpace(8.h),
                  RichText(
                    textAlign: TextAlign.start,
                    text: TextSpan(
                      text: "Additional Notes: ",
                      style: TextFontStyle.headline13w500c393939Poppins
                          .copyWith(color: AppColors.c353535),
                      children: [
                        TextSpan(
                          text: data?.notes ?? "",
                          style: TextFontStyle.headline13w400c393939Poppins
                              .copyWith(color: AppColors.c5F5F5F),
                        ),
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(16.h),
                  Text(
                    "Submitted Documentation",
                    style: TextFontStyle.headline15w500c353535poppins,
                  ),
                  UIHelper.verticalSpace(16.h),
                  CustomNetworkImageWidget(
                    height: 160.h,
                    width: double.infinity,
                    urls: data?.imageUrl ?? "",
                  ),
                  UIHelper.verticalSpace(12.h),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 10.h,
                        horizontal: 10.w,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.cF3F4F6,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(Assets.icons.pdf),
                          UIHelper.horizontalSpace(10.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data?.fileDetails?.originalName ?? "N/A",
                                  style: TextFontStyle
                                      .headline12w500c02537BPoppins
                                      .copyWith(color: AppColors.c111827),
                                ),
                                Text(
                                  "PDF • ${data?.fileDetails?.size}",
                                  style: TextFontStyle
                                      .headline10w400cFFFFFFPoppins
                                      .copyWith(color: AppColors.c878787),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(16.h),
                  Text(
                    "Measurement:",
                    style: TextFontStyle.headline15w500c353535poppins,
                  ),
                  UIHelper.verticalSpace(8.h),
                  // TableWithText(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Table(
                        border: TableBorder.all(),
                        columnWidths: <int, TableColumnWidth>{
                          0: FlexColumnWidth(5),
                          1: FlexColumnWidth(3),
                        },
                        children: <TableRow>[
                          TableRow(
                            children: <Widget>[
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 6.h, horizontal: 29.w),
                                child: Text(
                                  'Name',
                                  style: TextFontStyle
                                      .headline12w600cA5A5A5Poppins
                                      .copyWith(color: AppColors.c353535),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 6.h, horizontal: 29.w),
                                child: Text(
                                  'Value',
                                  style: TextFontStyle
                                      .headline12w600cA5A5A5Poppins
                                      .copyWith(color: AppColors.c353535),
                                ),
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(titile: "Swing (A)"),
                              TableRowWidget(
                                titile: data?.swingA ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Opening Width(B)',
                              ),
                              TableRowWidget(
                                titile: data?.widthB ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Opening Height (C)',
                              ),
                              TableRowWidget(
                                titile: data?.heightC ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Hinge Size (D)',
                              ),
                              TableRowWidget(
                                titile: data?.hingeD ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'First Hinge (E)',
                              ),
                              TableRowWidget(
                                titile: data?.firstHingeE ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Second Hinge (F)',
                              ),
                              TableRowWidget(
                                titile: data?.secondHingeF ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Third Hinge (if 4 hinges) (G)',
                              ),
                              TableRowWidget(
                                titile: data?.thirdHingeG ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Fourth Hinge (H)',
                              ),
                              TableRowWidget(
                                titile: data?.fourthHingeH ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Strike Size (I)',
                              ),
                              TableRowWidget(
                                titile: data?.strikeI ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Top of Strike (J)',
                              ),
                              TableRowWidget(
                                titile: data?.topStrikeJ ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'C/L Stike Hole (K)',
                              ),
                              TableRowWidget(
                                titile: data?.strikeHoleK ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Threshold Height (L)',
                              ),
                              TableRowWidget(
                                titile: data?.thresholdL ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Rabbet Frame',
                              ),
                              TableRowWidget(
                                titile: data?.frameM ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Door Thickness (O)',
                              ),
                              TableRowWidget(
                                titile: data?.thicknessO ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Hardware Rabbet (P)',
                              ),
                              TableRowWidget(
                                titile: data?.hardwareRabbetP ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Stop Height (Q)',
                              ),
                              TableRowWidget(
                                titile: data?.stopHeightQ ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Hinge Backset (R)',
                              ),
                              TableRowWidget(
                                titile: data?.hingeBacksetR ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Jamb Depth (T)',
                              ),
                              TableRowWidget(
                                titile: data?.jambDepthT ?? "",
                              ),
                            ],
                          ),
                          TableRow(
                            children: <Widget>[
                              TableRowWidget(
                                titile: 'Jamb Thickness (U)',
                              ),
                              TableRowWidget(
                                titile: data?.jambThicknessU ?? "",
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),

                  UIHelper.verticalSpace(20.h),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text:
                          "Note: Review the measurement details carefully before proceeding. Choose an action below or",
                      style: TextFontStyle.headline12w400cA5A5A5Poppins
                          .copyWith(color: AppColors.c555555),
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              NavigationService.navigateTo(
                                  Routes.forgetPassword);
                            },
                          text: "Go Back Home",
                          style: TextFontStyle.headline12w400cA5A5A5Poppins
                              .copyWith(
                            color: AppColors.allPrimaryColor,
                            decoration: TextDecoration.underline,
                          ),
                        )
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(32.h),
                  CustomButton(
                    onTap: () async {
                      // File imageFile = await getImageFileFromUrl(imageUrl);
                      submitMeasurementRx
                          .submitMeasurement(
                            doorName: data?.doorName ?? "",
                            floorNumber: data?.floorNumber ?? "",
                            buildingName: data?.buildingName ?? "",
                            buildingLocation: data?.buildingLocation ?? "",
                            notes: data?.notes ?? "",
                            swingA: data?.swingA ?? "",
                            widthB: data?.widthB ?? "",
                            heightC: data?.heightC ?? "",
                            hingeD: data?.hingeD ?? "",
                            firstHingeE: data?.firstHingeE ?? "",
                            secondHingeF: data?.secondHingeF ?? "",
                            thirdHingeG: data?.thirdHingeG ?? "",
                            fourthHingeH: data?.fourthHingeH ?? "",
                            strikeI: data?.strikeI ?? "",
                            topStrikeJ: data?.topStrikeJ ?? "",
                            strikeHoleK: data?.strikeHoleK ?? "",
                            thresholdL: data?.thresholdL ?? "",
                            frameM: data?.frameM ?? "",
                            thicknessO: data?.thicknessO ?? "",
                            hardwareRabbetP: data?.hardwareRabbetP ?? "",
                            stopHeightQ: data?.stopHeightQ ?? "",
                            hingeBacksetR: data?.hingeBacksetR ?? "",
                            jambDepthT: data?.jambDepthT ?? "",
                            jambThicknessU: data?.jambThicknessU ?? "",
                            imageUrl: data?.imageUrl ?? "",
                            file: data?.file ?? "",
                          )
                          .waitingForSucess()
                          .then((success) {
                        if (success) {
                          NavigationService.navigateTo(
                              Routes.measurmentSubmissionScreen);
                        }
                      });
                    },
                    btnName: "Submit for Processing",
                    textStaus: false,
                    borderRadius: 6.r,
                  ),
                  UIHelper.verticalSpace(8.r),
                  GestureDetector(
                    onTap: () {
                      NavigationService.navigateTo(Routes.step1);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(6.r),
                          border: Border.all(color: AppColors.allPrimaryColor)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            Assets.icons.add1,
                            width: 22.w,
                            // ignore: deprecated_member_use
                            color: AppColors.allPrimaryColor,
                          ),
                          Text(
                            "New Measurement",
                            style: TextFontStyle.headline16w500cFFFFFFPoppins
                                .copyWith(color: AppColors.allPrimaryColor),
                          ),
                        ],
                      ),
                    ),
                  )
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

class TableWithText extends StatelessWidget {
  const TableWithText({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AuthProvider>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Table(
          border: TableBorder.all(),
          columnWidths: <int, TableColumnWidth>{
            0: FlexColumnWidth(5),
            1: FlexColumnWidth(3),
          },
          children: <TableRow>[
            TableRow(
              children: <Widget>[
                Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 6.h, horizontal: 29.w),
                  child: Text(
                    'Name',
                    style: TextFontStyle.headline12w600cA5A5A5Poppins
                        .copyWith(color: AppColors.c353535),
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 6.h, horizontal: 29.w),
                  child: Text(
                    'Value',
                    style: TextFontStyle.headline12w600cA5A5A5Poppins
                        .copyWith(color: AppColors.c353535),
                  ),
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: provider.doornCnt.text.toString(),
                ),
                TableRowWidget(
                  titile: 'RHR',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Opening Width(B)',
                ),
                TableRowWidget(
                  titile: '60.78 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Opening Height (C)',
                ),
                TableRowWidget(
                  titile: '120.08 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Hinge Size (D)',
                ),
                TableRowWidget(
                  titile: '20 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'First Hinge (E)',
                ),
                TableRowWidget(
                  titile: '40 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Second Hinge (F)',
                ),
                TableRowWidget(
                  titile: '10.34 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Third Hinge (if 4 hinges) (G)',
                ),
                TableRowWidget(
                  titile: '15 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Fourth Hinge (H)',
                ),
                TableRowWidget(
                  titile: '56 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Strike Size (I)',
                ),
                TableRowWidget(
                  titile: '38 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Top of Strike (J)',
                ),
                TableRowWidget(
                  titile: '143 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'C/L Stike Hole (K)',
                ),
                TableRowWidget(
                  titile: '87 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Threshold Height (L)',
                ),
                TableRowWidget(
                  titile: '62 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Door Thickness (O)',
                ),
                TableRowWidget(
                  titile: '90 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Hardware Rabbet (P)',
                ),
                TableRowWidget(
                  titile: '24 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Stop Height (Q)',
                ),
                TableRowWidget(
                  titile: '08 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Hinge Backset (R)',
                ),
                TableRowWidget(
                  titile: '100 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Jamb Depth (T)',
                ),
                TableRowWidget(
                  titile: '3.5 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Jamb Thickness (U)',
                ),
                TableRowWidget(
                  titile: '1.5 inches',
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class TableRowWidget extends StatelessWidget {
  final String titile;
  const TableRowWidget({
    super.key,
    required this.titile,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 6.h, left: 29.w, bottom: 6.h),
      child: Text(
        titile,
        style: TextFontStyle.headline12w400cA5A5A5Poppins
            .copyWith(color: AppColors.c353535),
      ),
    );
  }
}

// class CustomPopUpMenuWidget extends StatelessWidget {
//   final VoidCallback editButton;
//   final VoidCallback shareButton;
//   final VoidCallback downloadButton;
//   final VoidCallback viewFloorPlanButton;
//   final VoidCallback deleteButton;

//   const CustomPopUpMenuWidget({
//     super.key,
//     required this.editButton,
//     required this.shareButton,
//     required this.downloadButton,
//     required this.viewFloorPlanButton,
//     required this.deleteButton,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return PopupMenuButton<String>(
//       icon: Icon(Icons.more_vert, color: AppColors.c000000),
//       color: AppColors.cFFFFFF,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16.r),
//       ),
//       onSelected: (value) {
//         switch (value) {
//           case 'edit':
//             editButton();
//             break;
//           case 'share':
//             shareButton();
//             break;
//           case 'download':
//             downloadButton();
//             break;
//           case 'floorplan':
//             viewFloorPlanButton();
//             break;
//           case 'delete':
//             deleteButton();
//             break;
//         }
//       },
//       itemBuilder: (context) => [
//         PopupMenuItem(value: 'edit', child: Text('Edit')),
//         PopupMenuItem(value: 'share', child: Text('Share')),
//         PopupMenuItem(value: 'download', child: Text('Download')),
//         PopupMenuItem(value: 'floorplan', child: Text('View Floorplan')),
//         PopupMenuItem(value: 'delete', child: Text('Delete')),
//       ],
//     );
//   }
// }
